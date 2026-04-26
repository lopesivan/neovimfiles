-- lua/config/lang/c/generate_javadoc.lua

-- Função recursiva para encontrar o nó da função que contém o cursor
local function find_function_node(node)
    if node:type() == "function_definition" or node:type() == "method_definition" then
        local start_row, _, end_row, _ = node:range()
        if row >= start_row and row <= end_row then
            return node
        end
    end

    for child in node:iter_children() do
        local found = find_function_node(child)
        if found then return found end
    end
end

-- Função para gerar e inserir comentários de estilo Javadoc para a
-- função sob o cursor
local function generate_javadoc_comment()
    local bufnr = vim.api.nvim_get_current_buf()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    row = row - 1 -- Ajuste porque as linhas no Neovim começam em 1

    -- Obtém o parser Tree-sitter e a árvore de sintaxe para o buffer atual
    local parser = vim.treesitter.get_parser(bufnr)
    local tree = parser:parse()[1]


    local function_node = find_function_node(tree:root())

    if function_node then
        -- Gera o comentário Javadoc
        local javadoc = "/**\n * A brief description. A more elaborate function description\n"
        for param in function_node:iter_children() do
            if param:type() == "parameter_list" then
                for parameter in param:iter_children() do
                    local param_name = vim.treesitter.get_node_text(parameter, bufnr)
                    javadoc = javadoc .. string.format(" * @param %s descrição do parâmetro\n", param_name)
                end
            end
        end
        javadoc = javadoc .. " * @see test_soma()\n"
        javadoc = javadoc .. " * @return descrição do retorno\n */\n"

        -- Obtém a linha de início da função
        local start_row, _, _, _ = function_node:range()

        -- Insere o comentário Javadoc acima da função
        vim.api.nvim_buf_set_lines(bufnr, start_row, start_row, false, vim.split(javadoc, "\n"))
    else
        print("Nenhuma função encontrada sob o cursor.")
    end
end

-- Vincula a função a um comando para fácil acesso
vim.api.nvim_create_user_command('GenerateJavadoc', generate_javadoc_comment, {})
