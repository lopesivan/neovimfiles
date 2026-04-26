local M = {}

local ts = vim.treesitter

local function node_text(node, bufnr)
    if not node then
        return ""
    end
    return vim.treesitter.get_node_text(node, bufnr)
end

local function get_parser(bufnr)
    local ok, parser = pcall(ts.get_parser, bufnr, "cpp")
    if not ok or not parser then
        vim.notify("Parser Tree-sitter de C++ não disponível", vim.log.levels.WARN)
        return nil
    end

    return parser
end

local function node_at_cursor(bufnr)
    local win = vim.api.nvim_get_current_win()
    local row, col = unpack(vim.api.nvim_win_get_cursor(win))
    row = row - 1

    local parser = get_parser(bufnr)
    if not parser then
        return nil
    end

    local trees = parser:parse()
    local tree = trees and trees[1]
    if not tree then
        return nil
    end

    local root = tree:root()
    return root:named_descendant_for_range(row, col, row, col)
end

local function ascend_function(node)
    while node and node:type() ~= "function_definition" do
        node = node:parent()
    end

    return node
end

local function find_function_declarator(node)
    while node and node:type() ~= "function_declarator" do
        node = node:field("declarator")[1]
    end

    return node
end

local function count_pointer_return_level(decl)
    local stars = 0
    local node = decl

    while node and node:type() ~= "function_declarator" do
        if node:type() == "pointer_declarator" then
            stars = stars + 1
        end

        node = node:field("declarator")[1]
    end

    return stars
end

local function get_function_name(func_decl, bufnr)
    local name_node = func_decl:field("declarator")[1]
    if not name_node then
        return "<anon>"
    end

    local t = name_node:type()

    if t == "identifier" or t == "field_identifier" then
        return node_text(name_node, bufnr)
    end

    local name_field = name_node:field("name")[1]
    if name_field then
        return node_text(name_field, bufnr)
    end

    return node_text(name_node, bufnr)
end

local function extract_param_name(param_text)
    local cleaned = param_text:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")

    cleaned = cleaned:gsub("%s*=%s*.*$", "")

    local name = cleaned:match("([%a_][%w_]*)%s*[%)]?$")
    return name or cleaned
end

local function extract_param_type(param_text, param_name)
    if not param_text or not param_name then
        return ""
    end

    local cleaned = param_text:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
    cleaned = cleaned:gsub("%s*=%s*.*$", "")

    local escaped_name = vim.pesc(param_name)

    local ptype = cleaned:gsub("%s*" .. escaped_name .. "%s*$", "")
    ptype = ptype:gsub("%s+$", "")

    return ptype
end

local function get_parameters(func_decl, bufnr)
    local params_node = func_decl:field("parameters")[1]
    local params = {}

    if not params_node then
        return params
    end

    for child in params_node:iter_children() do
        if child:type() == "parameter_declaration" then
            local text = node_text(child, bufnr)
            local name = extract_param_name(text)
            local ptype = extract_param_type(text, name)

            table.insert(params, {
                text = text,
                name = name,
                type = ptype,
            })
        end
    end

    return params
end

local function get_current_function_info(bufnr)
    bufnr = bufnr or vim.api.nvim_get_current_buf()

    if vim.bo[bufnr].filetype ~= "cpp" then
        vim.notify("Buffer atual não é C++", vim.log.levels.WARN)
        return nil
    end

    local node = node_at_cursor(bufnr)
    if not node then
        vim.notify("Nenhum nó Tree-sitter encontrado", vim.log.levels.WARN)
        return nil
    end

    local fdef = ascend_function(node)
    if not fdef then
        vim.notify("Cursor não está dentro de uma função C++", vim.log.levels.WARN)
        return nil
    end

    local type_node = fdef:field("type")[1]
    local return_type = type_node and node_text(type_node, bufnr) or "void"

    local decl = fdef:field("declarator")[1]
    if not decl then
        vim.notify("Função sem declarator", vim.log.levels.WARN)
        return nil
    end

    local pointer_level = count_pointer_return_level(decl)
    if pointer_level > 0 then
        return_type = return_type .. " " .. string.rep("*", pointer_level)
    end

    local func_decl = find_function_declarator(decl)
    if not func_decl then
        vim.notify("Não encontrei function_declarator", vim.log.levels.WARN)
        return nil
    end

    local func_name = get_function_name(func_decl, bufnr)
    local params = get_parameters(func_decl, bufnr)

    return {
        name = func_name,
        return_type = return_type,
        params = params,
        node = fdef,
        bufnr = bufnr,
    }
end

local function make_signature(info)
    local param_texts = {}

    for _, p in ipairs(info.params or {}) do
        table.insert(param_texts, p.text)
    end

    return info.return_type
        .. " "
        .. info.name
        .. "("
        .. table.concat(param_texts, ", ")
        .. ")"
end

function M.insert_doc_for_current_function(bufnr)
    local info = get_current_function_info(bufnr)
    if not info then
        return
    end

    local start_row = info.node:range()
    local signature = make_signature(info)

    local current_line = vim.api.nvim_buf_get_lines(
        info.bufnr,
        start_row,
        start_row + 1,
        false
    )[1] or ""

    local indent = current_line:match("^(%s*)") or ""

    local lines = {}

    table.insert(lines, "/**")
    table.insert(lines, " * @brief TODO: descrição de " .. info.name .. ".")
    table.insert(lines, " *")
    table.insert(lines, " * Assinatura:")
    table.insert(lines, " *   " .. signature .. ";")

    if #info.params > 0 then
        table.insert(lines, " *")
        for _, p in ipairs(info.params) do
            table.insert(lines, " * @param " .. p.name .. " " .. p.type)
        end
    end

    if info.return_type ~= "void" then
        table.insert(lines, " *")
        table.insert(lines, " * @return " .. info.return_type .. " Valor de retorno.")
    end

    table.insert(lines, " */")

    for i, line in ipairs(lines) do
        lines[i] = indent .. line
    end

    vim.api.nvim_buf_set_lines(
        info.bufnr,
        start_row,
        start_row,
        false,
        lines
    )

    vim.notify(
        "Comentário Doxygen inserido para função " .. info.name,
        vim.log.levels.INFO
    )
end

return M



--[[
/**
 * @brief TODO: descrição de soma.
 *
 * Assinatura:
 *   int soma(int a, int b);
 *
 * @param a int
 * @param b int
 *
 * @return int Valor de retorno.
 */
int soma(int a, int b) { return a + b; }

/**
 * @brief TODO: descrição de process.
 *
 * Assinatura:
 *   int process(const char *msg, int *value, const double &scale);
 *
 * @param msg const char *
 * @param value int *
 * @param scale const double &
 *
 * @return int Valor de retorno.
 */
int process(const char *msg, int *value, const double &scale) {
  if (!msg || !value) {
    return -1;
  }

  *value = *value * scale;
  std::cout << msg << ": " << *value << std::endl;

  return *value;
}


/**
 * @brief TODO: descrição de apply.
 *
 * Assinatura:
 *   int apply(int (*fn)(int, int), int a, int b);
 *
 * @param int int (*fn)(int, int)
 * @param a int
 * @param b int
 *
 * @return int Valor de retorno.
 */
int apply(int (*fn)(int, int), int a, int b) {
    return fn(a, b);
}
]]
