local set = vim.opt_local
set.shiftwidth = 4
set.tabstop = 4
set.shiftwidth = 4
set.commentstring = "// %s"

--# fold
if true then
    vim.opt_local.foldcolumn = "1"
    vim.opt_local.foldenable = true
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "v:lua.vim.lsp.foldexpr()"
    vim.opt_local.foldtext = require "config.foldtext"
end

--# Easy Align Delimiters                      c, f, ], ), (, "," VIRGULA, ";"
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

--# Setup projectionist
vim.g.projectionist_heuristics = {
    ["*.java"] = {
        ["*.java"] = {
            -- task: start/make/run/clean    local ...
            ["start"] = "jshell",
            ["make"] = "javac {file}",
            ["run"] = "lua require('config.neovim_dev').app('java',{'{file}'})",
            ["clean"] = "!rm {project}/{}.class",

            ["javac"] = "javac {}.java",
            ["java"] = "java {}",
            ["yabs_build"] = "build",

            -- task: make                    exite Makefile
            ["yabs_make_run"] = "make run",
            ["yabs_make"] = "make",
            ["yabs_clean"] = "clean",
            ["yabs_install"] = "install",
            ["yabs_uninstall"] = "uninstall",

            -- maven
            -- ["yabs_mvn_compile"] = "mvn_compile",
            -- ["yabs_mvn_run"] = "mvn_run",
            -- ["yabs_mvn_clean"] = "mvn_clean",
            -- ["yabs_mvn_jar"] = "mvn_jar",

            ["type"] = "java",
        },
    },
}

local nmap = require("config.dispatch").nmap

-- jshell         s ENTER
-- execute        r ENTER
-- make           m ENTER  *****
-- build          SPACE SPACE  b
-- clean          CTRL l
--
nmap { "s<CR>", "start", "jshell" }
nmap { "<space><CR>", "run", "Run" }
nmap { "r<CR>", "run", "Run" }
nmap { "<space><space>b", "yabs_build", "build", "javac/java" }
nmap { "<c-l>", "clean", "Remove" }

-- make ->   make       SPACE SPACE m
--           clean      SPACE SPACE c
--           install    SPACE SPACE i
--           uninstall  SPACE SPACE u
--           uninstall  SPACE SPACE r
--
nmap { "<space><space>m", "yabs_make", "make", "make" }
nmap { "<space><space>c", "yabs_clean", "clean", "clean" }
nmap { "<space><space>i", "yabs_install", "install", "install" }
nmap { "<space><space>u", "yabs_uninstall", "uninstall", "uninstall" }
nmap { "<space><space>r", "yabs_make_run", "make_run", "make run" }

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
