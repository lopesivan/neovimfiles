local M = {}

function M.load_ft_snippets()
  for _, ft_path in ipairs(vim.api.nvim_get_runtime_file("lua/config/snips/ft/*.lua", true)) do
    local chunk, err = loadfile(ft_path)
    if not chunk then
      vim.notify(("Erro ao carregar snippet %s: %s"):format(ft_path, err), vim.log.levels.ERROR)
    else
      chunk()
    end
  end
end

return M
