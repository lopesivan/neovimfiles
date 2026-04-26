require("config.globals")
require("config.options")
require("config.lazy")
require("config.filetype")
-- require("config.neovide")
--require "config.luarocks"
-- require "config.snips"

-- Disable deprecated messages
vim.deprecate = function() end
vim.lsp.inlay_hint.enable()

if vim.fn.argc(-1) == 0 then
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("NeovimPDE", { clear = true }),
    pattern = "VeryLazy",
    callback = function()
      require("config.autocmds")
      require("config.keymaps")
    end,
  })
else
  require("config.autocmds")
  require("config.keymaps")
end
