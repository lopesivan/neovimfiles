--# configure vim.opt_local
local set                      = vim.opt_local
set.shiftwidth                 = 4
set.shiftwidth                 = 4
set.commentstring              = "// %s"

--# Easy Align Delimiters                      f, ], ), (, w, "," VIRGULA, ";"
vim.g.easy_align_delimiters = {
    -- aperto d
    ["d"] = {
        ["pattern"] = "\\(const\\|constexpr\\|static\\)\\@<! ",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
    },
    -- aperto c
    ["c"] = {
        ["pattern"] = "\\/\\/",
        ["ignore_groups"] = { "String" },
        ["ignore_unmatched"] = 0,
    },
    -- aperto <
    ["<"] = {
        ["pattern"] = "<<",
        ["ignore_groups"] = { "String" },
        ["ignore_unmatched"] = 0,
    },
    -- aperto f
    ["f"] = {
        ["pattern"] = " \\ze\\S\\+\\s*[;=]",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
    },
    -- aperto ]
    ["]"] = {
        ["pattern"] = "[[\\]]",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },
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
    -- aperto w
    ["w"] = {
        ["pattern"] = "\\w",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },
    -- aperto _
    ["_"] = {
        ["pattern"] = "_\\w",
        ["left_margin"] = 1,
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

--# AsyncRun
vim.g.VimuxPromptString  = "mono"
vim.g.VimuxRunnerType    = "window"
vim.g.VimuxRunnerName    = "MONO"
vim.g.VimuxCloseOnExit   = 1

--# Setup projectionist
vim.g.projectionist_heuristics = {
    ["*.cs"] = {
        ["*.cs"] = {
            ["make"] = "mcs {file}",
            ["run"] = "lua require('config.neovim_dev').app('mono', {open}'{}.exe'{close})",
            ["clean"] = "lua require('config.neovim_dev').app('rm', {open}'{}.exe'{close})",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux mcs {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "cs",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "<leader><CR>", "run", "Run" }
nmap { "<c-l>", "clean", "Remove" }
nmap { "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" }
nmap { "<leader><leader>q", "quit", "Close window", "Close tmux window" }

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
