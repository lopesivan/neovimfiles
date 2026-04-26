--# configure vim.opt_local
local set = vim.opt_local
set.commentstring = "; %s"
set.shiftwidth = 4
set.tabstop = 4
set.softtabstop = 4
set.textwidth = 78
set.expandtab = true
set.autoindent = true

-- O and o, don't continue comments:
vim.opt.formatoptions = vim.opt.formatoptions - "o"

--# Surround

-- word
-- ^^^^
-- v select + S + 1
vim.b["surround_" .. vim.fn.char2nr("1")] = ";<CMD>\r<CR>"

-- word
-- ^^^^
-- v select + S + 2
vim.b["surround_" .. vim.fn.char2nr("2")] = ";<CMD>lua \r<CR>"

-- word
-- ^^^^
-- v select + S + 3
vim.b["surround_" .. vim.fn.char2nr("3")] = ";print(vim.inspect(\r))"

-- word
-- ^^^^
-- v select + S + p
vim.b["surround_" .. vim.fn.char2nr("p")] = ';print("\r")'
-- vim.b["surround_" .. vim.fn.char2nr "q"] = '"\r"'

--# fold
if false then
    vim.opt_local.foldcolumn = "1"
    vim.opt_local.foldenable = true
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "v:lua.vim.lsp.foldexpr()"
    vim.opt_local.foldtext = require("config.foldtext")
end

--# Setup projectionist

-- $ mit-scheme --quiet < a.scm
vim.b.scheme = "mit-scheme"

vim.g.projectionist_heuristics = {
    ["*.scm"] = {
        ["*.scm"] = {
            ["start"] = string.format("%s --load {file}", vim.b.scheme),
            ["make"] = string.format("%s --quiet < {file}", vim.b.scheme),
            ["run"] = string.format("lua require('config.neovim_dev').app('%s',{'--quiet', '--load', '{file}'})",
                vim.b.scheme),
            -- ["run"] = "lua require('config.neovim_dev').app('lua',{'{file}'})",
            ["load"] = string.format("lua require('config.neovim_dev').app('%s',{'--quiet', '--load', '{file}'})",
                vim.b.scheme),
            ["type"] = "scheme",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap({ "r<CR>", "load", ":luafile", ":luafile" })
nmap({ "<leader><CR>", "run", "nvim_dev Run", "lua file" })
nmap({ "s<CR>", "start", "Lua Interativo", "Lua Interativo" })

--# Easy Align Delimiters                      c, f, ], ), (, "," VIRGULA, ";"
vim.g.easy_align_delimiters = {
    -- aperto )
    [")"] = {
        ["pattern"] = "[()]",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto (
    ["("] = {
        ["pattern"] = "(",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto ,
    [","] = {
        ["pattern"] = "\\w\\+,",
        ["delimiter_align"] = "l",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto ;
    [";"] = {
        ["pattern"] = "\\w\\+;",
        ["delimiter_align"] = "l",
        ["left_margin"] = 1,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },
}

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
