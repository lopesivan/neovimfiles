-- make.lua - make
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-repo/neovim-pde/after/ftplugin

vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.textwidth = 78

vim.opt_local.wrap = false
vim.opt_local.smartcase = true
vim.opt_local.infercase = true

vim.opt_local.tabstop = 4       -- Size of a hard tabstop (ts).
vim.opt_local.shiftwidth = 4    -- Size of an indentation (sw).
vim.opt_local.expandtab = false
vim.opt_local.autoindent = true -- Copy indent from current line when starting a new line (ai).

vim.g.easy_align_delimiters = {
    -- aperto f
    ["#"] = {
        ["pattern"] = "#",
        ["ignore_groups"] = { "string" },
    },

    -- aperto \
    ["\\"] = {
        ["pattern"] = "\\\\",
        ["left_margin"] = 1,
        ["right_margin"] = 1,
        ["indentation"] = "deep",
        ["stick_to_left"] = 0,
        ["ignore_groups"] = { "string" },
    },
    -- aperto ]
    ["|"] = {
        ["pattern"] = "|",
        ["left_margin"] = 1,
        ["right_margin"] = 1,
        ["indentation"] = "deep",
        ["stick_to_left"] = 0,
        ["ignore_groups"] = { "string" },
    },
}

vim.g.projectionist_heuristics = {
    ["Makefile"] = {
        ["Makefile"] = {
            ["type"] = "make",
            -- yabs
            ["yabs_run"] = "make run",
            ["yabs_test"] = "make test",
            ["yabs_bear"] = "bear",

            ["yabs_make"] = "make",
            ["yabs_clean"] = "make clean",
            ["yabs_autogen"] = "autogen",
            ["yabs_install"] = "make install",
            ["yabs_uninstall"] = "make uninstall",
            -- ["yabs_nome_local"] = "nome do comando no yabs",
        },
    },
}

local nmap = require("config.dispatch").nmap
-- make ->
--           run        SPACE SPACE r
--           test       SPACE SPACE t
--           bear       SPACE SPACE b
--
--           make       SPACE SPACE m
--           clean      SPACE SPACE c
--           autogen.sh SPACE SPACE a
--           install    SPACE SPACE i
--           uninstall  SPACE SPACE u
--
nmap { "<space><space>r", "yabs_run", "run", "run" }
nmap { "<space><space>t", "yabs_test", "test", "test" }
nmap { "<space><space>b", "yabs_bear", "bear", "bear" }

nmap { "<space><space>m", "yabs_make", "make", "make" }
nmap { "<space><space>c", "yabs_clean", "clean", "clean" }
nmap { "<space><space>a", "yabs_autogen", "autogen", "autogen" }
nmap { "<space><space>i", "yabs_install", "install", "install" }
nmap { "<space><space>u", "yabs_uninstall", "uninstall", "uninstall" }

-- vim: fdm=marker:sw=4:sts=4:et
