--# configure vim.opt_local
local set = vim.opt_local
set.shiftwidth = 4
set.commentstring = "// %s"

--# Easy Align Delimiters          d, c, <, f, ], ), (, w, _, "," VIRGULA, ";"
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

--# surround                                                  v select + S + p

-- word
-- ^^^^
-- v select + S + p
vim.b["surround_" .. vim.fn.char2nr("p")] = "std::cout << \"\r\" << '\\n';"

--# VimuxRunner
vim.g.VimuxPromptString = "cpp"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+GDB"
vim.g.VimuxCloseOnExit = 1

--# Setup projectionist
vim.g.projectionist_heuristics = {
    ["*.cpp"] = {
        ["*.cpp"] = {

            -- task: start/make/run/clean    local ...
            ["start"] = "cling",
            ["make"] = "make {}",
            ["makelog"] = "lua require('config.neovim_dev').applog('make', {'{}'}, '{file}.log')",
            ["run"] = "lua require('config.neovim_dev').app('./{}')",
            ["dispatch"] = "rm {}",

            ["yabs_run"] = "run",

            -- task: make                    exite Makefile
            ["yabs_make"] = "make",
            ["yabs_make_run"] = "make run",
            ["yabs_clean"] = "make clean",
            ["yabs_autogen"] = "bash ./autogen.sh",
            ["yabs_install"] = "make install",
            ["yabs_uninstall"] = "make uninstall",
            ["yabs_build"] = "build",

            -- echo projectionist#query('CC')[0][1]
            ["CC"] =
            "g++-14 -std=c++17 -g -O0 -Wall -Werror -Wextra -Wshadow -Wpedantic -Wno-parentheses -c -o {}.o {}.cpp",
            -- "g++-14 -std=c++23 -g -O0 -Wall -Werror -Wextra -Wshadow -Wpedantic -Wno-parentheses -c -o {}.o {}.cpp",
            -- "c++ -g -O0 -std=c++17 -Wall -Wno-parentheses -c -o {}.o {}.cpp",

            -- echo projectionist#query('LD')[0][1]
            ["LD"] = "g++-17 -lm {}.o -o {}",

            ["BIN"] = "./{}",
            ["clean"] = "!rm {project}/{} {project}/{}.o",
            ["type"] = "cpp",
        },
    },
}

local nmap = require("config.dispatch").nmap
-- make ->   make      SPACE SPACE m
--           clean     SPACE SPACE c
--           autogen   SPACE SPACE a
--           install   SPACE SPACE i
--           uninstall SPACE SPACE u
--
nmap({ "<space><space>a", "yabs_autogen", "autogen", "autogen" })
nmap({ "<space><space>m", "yabs_make", "make", "make" })
nmap({ "<space><space>c", "yabs_clean", "clean", "clean" })
nmap({ "<space><space>i", "yabs_install", "install", "install" })
nmap({ "<space><space>u", "yabs_uninstall", "uninstall", "uninstall" })

-- cling          s ENTER
-- execute        r ENTER
-- make           m ENTER  *****
-- build          SPACE SPACE  b
-- clean          CTRL l
--
nmap({ "s<CR>", "start", "cling" })
-- nmap { "r<CR>", "run", "Run" }
nmap({ "<space><CR>", "run", "run", "run" })
-- nmap { "<space><CR>", "make", "make", "make" }
nmap({ "<space><space>r", "yabs_make_run", "make run", "make run" })
nmap({ "<space><space>l", "makelog", "makelog", "make and save log" })
nmap({ "<space><space>b", "yabs_build", "build", "g++ build" })
nmap { "<c-l>", "clean", "Remove" }
-- nmap({ "<c-l>", "dispatch", "Dispatch" })

vim.treesitter.query.set(
    "cpp",
    "folds",
    [[
          [
           (switch_statement)
           (case_statement)
           (comment)
           (function_definition)
          ] @fold
          ]]
)

--# Menu2Quick Debuger                                                   <F12>
-- vim.cmd [[
-- nmenu Debuger.HelpDispatch  :exe " normal m?"
-- nmenu Debuger.Start  :Start
-- nmenu Debuger.Start!  :Start!
-- nmenu Debuger.Dispatch  :Dispatch
-- nmenu Debuger.Dispatch!  :Dispatch!
-- nmenu Debuger.Spawn  :Spawn
-- nmenu Debuger.FocusDispatch :FocusDispatch
-- nmenu Debuger.clean   :exe " !rm ".projectionist#query('bin')[0][1]
-- ]]
-- vim.api.nvim_set_keymap(
--     "n",
--     "<F12>",
--     "<Cmd>call Menu2Quick('Debuger', 'n')<CR>",
--     { noremap = true, silent = true }
-- )

--# formatting
local null_ls = require("null-ls")

null_ls.setup({
    sources = {
        null_ls.builtins.formatting.astyle,
    },
})

--# FORMAT
vim.keymap.set("n", "<leader>fc1", function()
    require("config.clang_format_selector").select_template()
end, { desc = "Selecionar .clang-format" })
vim.keymap.set("n", "<leader>fc2", function()
    require("config.astylerc_format_selector").select_template()
end, { desc = "Selecionar .astylerc" })

--# Doxygen ....................................................... COMMENTED
vim.keymap.set("n", "<leader>r0", function()
    require("config.ts.cpp.cpp").insert_doc_for_current_function()
end, { desc = "Inserir Javadoc na função C atual" })

vim.keymap.set("n", "<leader>r1", function()
    require("config.ts.cpp.debug_printf").insert_debug_printf_for_assignment()
end, { desc = "Inserir printf de debug para assignment" })

--# obsolete ....................................................... COMMENTED

-- clang
-- vim.opt_local.makeprg="clang++-12 -Wall -Werror -Wpedantic -fstandalone-debug -std=c++17 -D_GLIBCXX_DEBUG -g -o build/%< %"

-- CMake
-- vim.opt_local.makeprg = "cd build/debug && make -j 16"
-- note 16 is hardware concurrency for build
-- make does an "out of tree build," thats why we cd into a diff directory
-- this assumes you've run cmake ../.. inside build/debug ahead of time to generate the makefile

-- gcc
-- vim.opt_local.makeprg="g++ -Wall -Werror -Wpedantic -std=c++17 -g -o build/%< %"

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
