-- javascript.lua - javascript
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

vim.g.VimuxPromptString = "typescript"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+TYPESCRIPT"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
  ["*.ts"] = {
    ["*.ts"] = {
      ["alternate"] = "build/src/{}.js",
      ["start"] = "npm run start",
      ["make"] = "npm run compile",
      ["run"] = "lua require('config.neovim_dev').app('node', {'build/src/{}.js'})",
      ["sracecr"] = "lua require('config.neovim_dev').app('npx', {'ts-node','{file}'})",
      ["scr"] = "lua require('config.neovim_dev').app('npx', {'ts-node','{file}'})",
      ["dispatch"] = "npm run app",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux npm run app",
      ["quit"] = "call VimuxCloseRunner()",
      ["clean"] = "!rm build/src/{}.js",
      ["type"] = "typesctipt",
    },
  },
}

local nmap = require("config.dispatch").nmap
nmap({ "s<CR>", "start", "node" })
nmap({ "<leader><CR>", "run", "node" })
nmap({ "r<CR>", "scr", "nvim_dev Run" })
nmap({ "d<CR>", "dispatch", "Dispatch" })
nmap({ "<c-l>", "clean", "Remove" })
-- nmap { "<leader><CR>", "scr", "nvim_dev Run" }
-- nmap { "m<CR>", "make", "Make" }
nmap({ "<leader><leader><CR>", "async_run", "Async Run" })
nmap({ "<leader><leader>q", "quit", "Close window" })

-- vim: fdm=marker:sw=4:sts=4:et
