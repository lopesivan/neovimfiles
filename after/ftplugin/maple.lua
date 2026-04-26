vim.opt_local.commentstring = "# %s"
-- vim.opt_local.errorformat = '%+I%.%#'

vim.opt_local.foldcolumn = "1"
vim.opt_local.foldenable = true
vim.opt_local.foldmethod = "expr"
-- vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt_local.foldexpr = "v:lua.vim.lsp.foldexpr()"
vim.opt_local.foldtext = require "config.foldtext"

vim.g.easy_align_delimiters = {
    -- aperto <
    ["="] = {
        ["pattern"] = ":=",
        ["ignore_groups"] = { "String" },
        ["ignore_unmatched"] = 0,
    },
}
vim.g.VimuxPromptString = "maple"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+Maple"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
    ["*.maple"] = {
        ["*.maple"] = {
            ["start"] = "maple -i {file}",
            ["make"] = "maple -q {file}",
            ["run"] = "lua require('config.neovim_dev').app('maple',{'-q','{file}'})",
            -- ["yabs_run"] = "run",
            -- ["yabs_debug"] = "debug",
            -- ["yabs_monitor"] = "monitor",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux maple -q {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "maple",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "s<CR>", "start", "maple", "run maple server" }
nmap { "<leader><CR>", "run", "nvim_dev Run", "Run in Console" }
nmap { "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" }
nmap { "<leader><leader>q", "quit", "Close window", "Close tmux window" }

local add_semicolon_to_end_of_line = function()
    -- Obtém a linha atual
    local line = vim.api.nvim_get_current_line()
    -- Remove espaços em branco das extremidades
    local trimmed_line = vim.trim(line)
    -- Verifica se já termina com ;
    if not trimmed_line:match ";$" then
        -- Adiciona ; ao final da linha
        vim.api.nvim_set_current_line(line .. ";")
    end
end

-- Ajustando a função global corretamente
_G.add_semicolon = function()
    add_semicolon_to_end_of_line()
end

vim.api.nvim_set_keymap(
    "n",
    "<leader>;",
    "<CMD>call v:lua.add_semicolon()<CR>",
    { noremap = true, silent = true }
)

-- local filename = vim.fn.expand "%"
-- vim.b.start = string.format("maple -i %s", filename)
