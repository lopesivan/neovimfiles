local M = {}

local Terminal = require("toggleterm.terminal").Terminal

local cmd = "/home/ivan/.pyenv/shims/cling --nologo -std=c++1z"

local command_client = Terminal:new {
  cmd = cmd,
  dir = vim.fn.expand "%:p",
  hidden = true,
  direction = "float",
  float_opts = {
    border = "double",
  },
}

function M.command_toggle()
  command_client:toggle()
  --  FIXME: 💩   > esse trecho de código ativa o modifiable para on, assim
  --  podemos interagir com o programa ao entrar no modo de inserção
  local bufnr = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_set_option(bufnr, "modifiable", true)
end

return M
