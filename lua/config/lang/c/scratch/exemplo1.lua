-- lua/config/lang/c/scratch/exemplo1.lua

-- Exemplo de definição de função para demonstração
-- local function_text = [[
-- void minhaFuncao(int arg1, float arg2, char* arg3)
-- {
--     // Implementação da função
-- }
-- ]]
local function_text = [[
void minhaFuncao(int arg1, float arg2, char* arg3)
]]

-- Função para extrair e imprimir o nome da função e seus argumentos
local function print_function_name_and_args(function_definition)
    -- Encontra o nome da função e a string dos argumentos usando padrões Lua
    local function_name, args_string = function_definition:match("(%w+)%s*%((.-)%)")

    -- Imprime o nome da função
    print("Nome da função: " .. function_name)

    -- Separa e imprime os argumentos, removendo os tipos
    for arg in args_string:gmatch("[^,%s]+%s+([^,%s]+)") do
        print("Argumento: " .. arg)
    end
end

-- Chamada da função com o texto de exemplo
print_function_name_and_args(function_text)
