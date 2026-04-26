local M = {}

--- Substitui a palavra sob o cursor da linha seguinte até o final do arquivo
M.substituir_palavra_abaixo = function()
  -- Obter a palavra sob o cursor
  local palavra = vim.fn.expand("<cword>")

  -- Solicitar novo valor ao usuário
  local novo = vim.fn.input("Substituir \"" .. palavra .. "\" por: ")

  if novo == "" then
    print("Substituição cancelada.")
    return
  end

  -- Obter a linha atual do cursor e preparar comando
  local linha_atual = vim.fn.line(".") + 1
  local comando = string.format(":%d,$s/\\<%s\\>/%s/g", linha_atual, palavra, novo)

  -- Executar comando no Neovim
  vim.cmd(comando)
end

return M

