local M = {}

local ts = vim.treesitter

local function node_text(node, bufnr)
    return vim.treesitter.get_node_text(node, bufnr)
end

local function node_at_cursor(bufnr)
    local win = vim.api.nvim_get_current_win()
    local row, col = unpack(vim.api.nvim_win_get_cursor(win))
    row = row - 1
    local parser = ts.get_parser(bufnr, "cpp")
    local tree = parser:parse()[1]
    local root = tree:root()
    return root:named_descendant_for_range(row, col, row, col)
end

local function ascend_function(node)
    while node and node:type() ~= "function_definition" do
        node = node:parent()
    end
    return node
end

local function ascend_assignment(node)
    while node and node:type() ~= "assignment_expression" do
        node = node:parent()
    end
    return node
end

local function ascend_expr_stmt(node)
    while node and node:type() ~= "expression_statement" do
        node = node:parent()
    end
    return node
end

-- Extrai identificador e profundidade de ponteiro de um declarator
-- lida com pointer_declarator, array_declarator, init_declarator etc.
local function extract_decl_name_and_ptrdepth(decl_node, bufnr)
    local ptr_depth = 0
    local node = decl_node

    -- Se for init_declarator, desce para o field "declarator"
    if node:type() == "init_declarator" then
        node = node:field("declarator")[1]
    end

    while node do
        local t = node:type()
        if t == "pointer_declarator" then
            ptr_depth = ptr_depth + 1
            node = node:field("declarator")[1]
        elseif t == "array_declarator" then
            node = node:field("declarator")[1]
        elseif t == "identifier" then
            local name = node_text(node, bufnr)
            return name, ptr_depth
        else
            -- tenta descer em "declarator" genérico
            local inner = node:field("declarator")[1]
            if not inner then
                break
            end
            node = inner
        end
    end

    return nil, ptr_depth
end

-- Mapeia nome → tipo C completo (com ponteiros)
local function collect_param_types(fdef, bufnr)
    local map = {}

    local decl = fdef:field("declarator")[1]
    if not decl then
        return map
    end

    local func_decl = decl
    while func_decl and func_decl:type() ~= "function_declarator" do
        func_decl = func_decl:field("declarator")[1]
    end

    if not func_decl then
        return map
    end

    local params = func_decl:field("parameters")[1]
    if not params then
        return map
    end

    for child in params:iter_children() do
        if child:type() == "parameter_declaration" then
            local type_node = child:field("type")[1]
            local base_type = type_node and node_text(type_node, bufnr) or ""
            local decl_node = child:field("declarator")[1]
            if decl_node then
                local name, ptr_depth = extract_decl_name_and_ptrdepth(decl_node, bufnr)
                if name then
                    local ctype = base_type
                    if ptr_depth > 0 then
                        ctype = ctype .. " " .. string.rep("*", ptr_depth)
                    end
                    map[name] = ctype
                end
            end
        end
    end

    return map
end

-- Declarações locais antes da linha "limit_row"
local function collect_local_types(fdef, bufnr, limit_row, map)
    map = map or {}

    local body = fdef:field("body")[1]
    if not body then
        return map
    end

    for child in body:iter_children() do
        local srow = child:range()
        if srow > limit_row then
            break
        end

        if child:type() == "declaration" then
            local type_node = child:field("type")[1]
            local base_type = type_node and node_text(type_node, bufnr) or ""

            local decl_node = child:field("declarator")[1]
            if decl_node then
                local name, ptr_depth = extract_decl_name_and_ptrdepth(decl_node, bufnr)
                if name then
                    local ctype = base_type
                    if ptr_depth > 0 then
                        ctype = ctype .. " " .. string.rep("*", ptr_depth)
                    end
                    map[name] = ctype
                end
            end
        end
    end

    return map
end

local function format_for_ctype(ctype)
    if not ctype or ctype == "" then
        return "%d"
    end

    -- char*
    if ctype:match("char%s*%*") then
        return "%s"
    end

    -- char "simples"
    if ctype:match("char") and not ctype:match("%*") then
        return "%c"
    end

    -- float/double
    if ctype:match("float") or ctype:match("double") then
        return "%f"
    end

    -- outros ponteiros
    if ctype:match("%*") then
        return "%p"
    end

    -- default: inteiros
    return "%d"
end

--- Insere um printf de debug logo abaixo de uma atribuição "x = ...;"
--- na linha onde o cursor estiver (ou dentro da expressão).
function M.insert_debug_printf_for_assignment(bufnr)
    bufnr = bufnr or vim.api.nvim_get_current_buf()

    if vim.bo[bufnr].filetype ~= "cpp" then
        vim.notify("Buffer atual não é C++", vim.log.levels.WARN)
        return
    end

    local node = node_at_cursor(bufnr)
    if not node then
        vim.notify("Nenhum nó Tree-sitter encontrado", vim.log.levels.WARN)
        return
    end

    local assign = ascend_assignment(node)
    if not assign then
        vim.notify("Cursor não está dentro de um assignment_expression", vim.log.levels.WARN)
        return
    end

    local left = assign:field("left")[1]
    if not left or left:type() ~= "identifier" then
        vim.notify("Assignment não tem identificador simples à esquerda", vim.log.levels.WARN)
        return
    end

    local var_name = node_text(left, bufnr)

    -- Sobe para a função
    local fdef = ascend_function(assign)
    if not fdef then
        vim.notify("Assignment não está dentro de um function_definition", vim.log.levels.WARN)
        return
    end

    local assign_start_row = assign:range()

    -- Mapa de tipos: parâmetros + locais até a linha da atribuição
    local types = collect_param_types(fdef, bufnr)
    types = collect_local_types(fdef, bufnr, assign_start_row, types)

    local ctype = types[var_name]
    local fmt = format_for_ctype(ctype)

    -- Sobe até a expression_statement para inserir printf abaixo da linha
    local expr_stmt = ascend_expr_stmt(assign)

    local srow, erow
    if expr_stmt then
        srow, _, erow, _ = expr_stmt:range()
    else
        srow, _, erow, _ = assign:range()
    end

    if not srow then
        vim.notify("Falha ao obter range da expressão/atribuição", vim.log.levels.ERROR)
        return
    end

    -- Se por algum motivo erow vier nil, usa srow como fallback
    erow = erow or srow

    -- Pega indentação da linha
    local line = vim.api.nvim_buf_get_lines(bufnr, srow, srow + 1, false)[1] or ""
    local indent = line:match("^(%s*)") or ""

    -- Monta a linha de printf
    -- local printf_line = string.format(
    --     '%sstd::cout << "DEBUG %s = " << %s << std::endl;',
    --     indent,
    --     var_name,
    --     var_name
    -- )

    -- 🔥 Versão MELHOR (com tipo)
    local printf_line = string.format(
        '%sstd::cout << "[DEBUG] %s (%s) = " << %s << std::endl;',
        indent,
        var_name,
        ctype or "unknown",
        var_name
    )

    -- 🚀 Versão ainda melhor (com arquivo/linha)
    -- local printf_line = string.format(
    --     '%sstd::cout << "[DEBUG %s:%d] %s = " << %s << std::endl;',
    --     indent,
    --     vim.fn.expand("%:t"),
    --     srow + 1,
    --     var_name,
    --     var_name
    -- )

    -- Insere abaixo da expressão/atribuição
    vim.api.nvim_buf_set_lines(bufnr, erow + 1, erow + 1, false, { printf_line })

    vim.notify(string.format('Inserido debug para "%s" (tipo: %s, fmt: %s)', var_name, ctype or "desconhecido", fmt))
end

return M
