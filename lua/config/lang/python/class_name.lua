local M = {}

-- Função auxiliar para percorrer os nós da árvore
local function visit_nodes(node)
  -- Se o nó representa uma definição de classe
  if node:type() == "class_definition" then
    -- Obtém o nome da classe, que é o primeiro filho do nó de definição de classe
    local class_name_node = node:child(1)
    if class_name_node then
      -- Extrai o texto do nó do nome da classe
      local class_name = vim.treesitter.get_node_text(class_name_node, 0)
      print("Classe encontrada:", class_name)
    end
  end

  -- Visita recursivamente todos os nós filhos
  for child in node:iter_children() do
    visit_nodes(child)
  end
end
-- Função para imprimir os nomes das classes em um arquivo Python
M.print = function()
  -- Verifica se o buffer atual é um arquivo Python
  if vim.bo.filetype ~= "python" then
    print "Este script é apenas para arquivos Python."
    return
  end

  -- Obtém o parser Tree-sitter para o buffer atual
  local parser = vim.treesitter.get_parser(0, "python")
  local tree = parser:parse()[1] -- Assume que há apenas uma árvore de análise

  -- Começa a visitar a partir do nó raiz da árvore
  visit_nodes(tree:root())
end

-- Para testar, abra um arquivo Python no Neovim e execute
-- :lua require("config.lang.python.class_name").print()

return M
