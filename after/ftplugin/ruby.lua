-- ruby.lua - ruby
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-repo/neovim-pde/after/ftplugin

vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.textwidth = 78

vim.opt_local.expandtab = true
vim.opt_local.wrap = false
vim.opt_local.smartcase = true
vim.opt_local.infercase = true

vim.b["surround_" .. vim.fn.char2nr "p"] = "puts('\r')"

vim.g.VimuxPromptString = "ruby"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+RUBY"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
  ["*.rb"] = {
    ["*.rb"] = {
      ["start"] = "irb -I . -r ./{file}",
      ["make"] = "ruby {file}",
      ["run"] = "lua require('config.neovim_dev').app('ruby',{'{file}'})",
      -- ["yabs_run"] = "run",
      -- ["yabs_debug"] = "debug",
      -- ["yabs_monitor"] = "monitor",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux ruby {file}",
      ["quit"] = "call VimuxCloseRunner()",
      ["type"] = "ruby",
    },
  },
}

local nmap = require("config.dispatch").nmap
nmap { "s<CR>", "start", "irb" }
nmap { "<leader><CR>", "run", "nvim_dev Run" }
nmap { "<leader><leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }

-- nmap { "r<CR>", "yabs_run", "Run" }
-- nmap { "d<CR>", "yabs_debug", "Debug" }
-- nmap { "d<CR>", "yabs_monitor", "Monitor" }
-- vim: fdm=marker:sw=4:sts=4:et

-- vim: fdm=marker:sw=4:sts=4:et
