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

vim.g.VimuxPromptString = "javascript"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+JAVASCRIPT"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
    ["*.js"] = {
        ["*.js"] = {
            ["start"] = "node ./{file}",
            ["make"] = "node {file}",
            ["run"] = "lua require('config.neovim_dev').app('node',{'{file}'})",
            ["dispatch"] = "node {file}",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux node {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "javascript",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "<leader><CR>", "run", "nvim_dev Run" }
nmap { "s<CR>", "start", "Node" }
-- nmap { "m<CR>", "make", "Make" }
nmap { "<leader><leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }

-- vim: fdm=marker:sw=4:sts=4:et
