-- programa em lua

-- local set = vim.opt_local

-- vim.keymap.set("n", "<space>td", function()
--     require("dap-go").debug_test()
-- end, { buffer = 0 })

vim.b["surround_" .. vim.fn.char2nr("p")] = 'fmt.Println("\r");'

vim.g.quickmenu_options = "HL"
vim.g.VimuxPromptString = "go"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+GO"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
    ["*.go"] = {
        ["*.go"] = {
            ["start"] = "go build",
            ["make"] = "go build && ./`go list -m`",
            ["run"] = "lua require('config.neovim_dev').app('go',{'run','{file}'})",
            ["dispatch"] = "./`go list -m`",
            ["clean"] = "!rm `go list -m`",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux go run {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "go",
        },
    },
}
local map = require("config.dispatch").nmap
map({ "s<CR>", "start", "Go build", "Go build" })
map({ "r<CR>", "dispatch", "Run" })
map({ "<leader><CR>", "run", "nvim_dev Run", "go run file" })
map({ "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" })
map({ "<leader><leader>q", "quit", "Close window", "Close tmux window" })
map({ "<c-l>", "clean", "Remove", "remove module" })



-- Dap
-- Go
local dap = require("dap")
dap.adapters.delve = {
    type = "server",
    port = "${port}",
    executable = {
        command = "dlv",
        args = { "dap", "-l", "127.0.0.1:${port}" },
    },
}

dap.configurations.go = {
    {
        type = "delve",
        name = "Debug",
        request = "launch",
        program = "${file}",
    },
    {
        type = "delve",
        name = "Debug test",
        request = "launch",
        mode = "test",
        program = "${file}",
    },
    {
        type = "delve",
        name = "Debug Package",
        request = "launch",
        program = "${fileDirname}",
    },
}
