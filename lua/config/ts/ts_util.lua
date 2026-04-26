-- lua/config/ts_util.lua
local M = {}
local ts = vim.treesitter

-- Captura:
-- 1) function_declaration (nome + parameters)
-- 2) local_declaration/assignment com function_definition (pega nome da variável + parameters)
-- 3) assignment "solto" com function_definition (não-local) idem
local QUERY_SRC = [[
  ;; --- Declarações nomeadas (globais e locais) ---
  (function_declaration
    name: (_) @fname
    parameters: (parameters) @params)

  ;; --- local <name> = function(...) ... end ---
  (local_declaration
    (variable_declaration
      (assignment_statement
        (variable_list
          name: (identifier) @fname)
        (expression_list
          value: (function_definition
            parameters: (parameters) @params)))))

  ;; --- <name> = function(...) ... end ---
  (assignment_statement
    (variable_list
      name: (identifier) @fname)
    (expression_list
      value: (function_definition
        parameters: (parameters) @params)))
]]

local function compile_query(lang, src)
  local ok, q = pcall(ts.query.parse, lang, src)
  if ok and q then return q end
  error("Falha ao compilar query para '" .. tostring(lang) .. "'. Detalhes: " .. tostring(q))
end

local function node_text_safe(node, bufnr)
  if type(node) ~= "userdata" then return nil end
  local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
  return ok and txt or nil
end

function M.ts_funx()
  local bufnr = 0
  local lang = "lua" -- ou use vim.bo[0].filetype se preferir

  local okp, parser = pcall(ts.get_parser, bufnr, lang)
  if not okp or not parser then
    print("Erro: parser TS para '" .. tostring(lang) .. "' indisponível. Rode :TSInstall lua")
    return
  end

  local query
  local okq, err = pcall(function() query = compile_query("lua", QUERY_SRC) end)
  if not okq then
    print(err)
    return
  end

  local tree = parser:parse()[1]
  if not tree then
    print("Erro: parse falhou (árvore nil)")
    return
  end
  local root = tree:root()

  local found = 0
  for _, match in query:iter_matches(root, bufnr, 0, -1) do
    found = found + 1
    local fname_node  = match[1] -- @fname
    local params_node = match[2] -- @params

    local fname = node_text_safe(fname_node, bufnr) or "<sem_nome>"

    -- Se o nome vier qualificado (T.foo / T:bar), pegue só o identificador final (opcional):
    fname = fname:match("([%w_]+)$") or fname

    local params = {}
    if type(params_node) == "userdata" then
      for child in params_node:iter_children() do
        if child:named() then
          local ct = child:type()
          if ct == "identifier" or ct == "vararg" then
            local ptxt = node_text_safe(child, bufnr)
            if ptxt and ptxt ~= "" then table.insert(params, ptxt) end
          end
        end
      end
    end

    if #params > 0 then
      print(string.format("função: %s | params: %s", fname, table.concat(params, ", ")))
    else
      print(string.format("função: %s | params: (nenhum)", fname))
    end
  end

  if found == 0 then
    print("Nenhuma função encontrada pelos padrões (declaração ou function atribuída).")
  end
end

return M

