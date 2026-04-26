-- programa em lua
local set = vim.opt_local
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.smarttab = true

-- fold
if true then
    set.foldcolumn = "1"
    set.foldenable = true
    set.foldmethod = "expr"
    -- set.foldexpr = "v:lua.vim.lsp.foldexpr()"
    set.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    set.foldtext = require("config.fold.python.foldtext")
end
-- vim.b.start="ipython -i %"

vim.b["surround_" .. vim.fn.char2nr("p")] = 'print ("\r")'
-- vim.b["surround_" .. vim.fn.char2nr "q"] = '"\r"'

vim.g.VimuxPromptString = "python"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+PYTHON"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
    ["*.py"] = {
        ["*.py"] = {
            ["start"] = "ipython -i {file}",
            ["make"] = "python {file}",
            ["run"] = "lua require('config.neovim_dev').app('python',{'{file}'})",
            ["pythonlog"] = "lua require('config.neovim_dev').applog('python', {'{file}'}, '{}.log')",
            -- ["yabs_run"] = "run",
            -- ["yabs_debug"] = "debug",
            -- ["yabs_monitor"] = "monitor",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux python {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "python",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap({ "s<CR>", "start", "Ipython", "Run python interpreter" })
nmap({ "<leader><CR>", "run", "nvim_dev Run", "Run python" })

nmap({ "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" })
nmap({ "<leader><leader>q", "quit", "Close window", "Close tmux window" })
nmap({ "<space><space>l", "pythonlog", "pythonlog", "python and save log" })

-- nmap { "r<CR>", "yabs_run", "Run" }
-- nmap { "d<CR>", "yabs_debug", "Debug" }
-- nmap { "d<CR>", "yabs_monitor", "Monitor" }

vim.cmd([[
nmenu Debuger.Start  :exe " ".projectionist#query('start')[0][1]
nmenu Debuger.Stop   :exe " ".projectionist#query('stop')[0][1]
nmenu Debuger.Toggle :exe " ".projectionist#query('toggle')[0][1]
nmenu Debuger.toHTML :lua require('dap').toggle_breakpoint()
nmenu Debuger.Slide  :lua require'telegraph'.telegraph({cmd='lookatme {filepath} --live-reload --style gruvbox-dark', how='tmux'})
]])

vim.api.nvim_set_keymap("n", "<F12>", "<Cmd>call Menu2Quick('Debuger', 'n')<CR>", { noremap = true, silent = true })

-- -- after/plugin/wxpython_runner.lua
-- vim.keymap.set("n", "<leader>rw", ":RunWxPython<CR>", {
-- 	noremap = true,
-- 	silent = true,
-- 	desc = "Executa script Python com wxPython no Neovim",
-- })
--
local null_ls = require("null-ls")

null_ls.setup({
    sources = {
        -- null_ls.builtins.formatting.black,
        null_ls.builtins.formatting.autopep8,
        -- null_ls.builtins.completion.luasnip,
        -- null_ls.builtins.completion.tags,
    },
})


-- Dap
-- Python (debugpy) -- $ uv tool install debugpy@latest
local dap = require("dap")
dap.adapters.debugpy = function(cb, config)
    if config.request == "attach" then
        cb({
            type = "server",
            port = config.connect.port,
            host = config.connect.host or "127.0.0.1",
        })
    else
        cb({
            type = "executable",
            command = "debugpy-adapter",
        })
    end
end

dap.configurations.python = {
    {
        type = "debugpy",
        request = "launch",
        name = "Launch file",
        program = "${file}",
        python = function()
            local root = vim.fs.root(0, ".venv")
            return { root and root .. "/.venv/bin/python" or "python3" }
        end,
        cwd = function()
            return vim.fs.root(0, ".venv") or vim.fn.getcwd()
        end,
    },
}
