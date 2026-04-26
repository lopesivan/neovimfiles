-- spice.lua - spice
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-repo/neovim-pde/after/ftplugin

vim.opt_local.commentstring = "* %s"

vim.g.VimuxPromptString = "ngspice"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+NGSpice"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
    ["*.sp"] = {
        ["*.sp"] = {
            ["start"] = "ngspice {file}",
            ["dispatch"] = "make clean",
            ["make"] = "make",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux ngspice -b {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["run"] = "lua require('config.neovim_dev').app('ngspice',{'-b','{file}'})",
            ["type"] = "spice",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "s<CR>", "start", "NGSpice Interativo" }
nmap { "<c-l>", 'dispatch', 'Dispatch' }
nmap { "<leader><CR>", "run", "nvim_dev Run", "ngspice -b file" }
nmap { "<leader><leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }
-- vim: fdm=marker:sw=4:sts=4:et
