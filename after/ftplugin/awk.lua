vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.textwidth = 78

vim.opt_local.expandtab = true
vim.opt_local.wrap = false
vim.opt_local.smartcase = true
vim.opt_local.infercase = true

vim.opt_local.commentstring = "# %s"

vim.g.VimuxPromptString = "awk"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+AWK"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
    ["*.awk"] = {
        ["*.awk"] = {
            ["dispatch"] = "awk -f {file} <<< '\\n'",
            ["make"] = "awk -f {file} <<< '\\n'",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux awk -f {file} <<< '\\n'",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "awk",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "<leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }
-- nmap { "m<CR>", "make", "Make" }
nmap { "d<CR>", "dispatch", "Dispatch" }
