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
	["*.cling"] = {
		["*.cling"] = {

			-- task: start/make/run/clean    local ...
			["start"] = "cling",
			["run"] = "lua require('config.neovim_dev').app('cling',{'-std=c++17','{file}'})",
			["type"] = "cling",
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

-- cling          s ENTER
-- execute        r ENTER
-- make           m ENTER  *****
-- build          SPACE SPACE  b
-- clean          CTRL l
--
nmap({ "s<CR>", "start", "cling" })
nmap({ "<space><CR>", "run", "run", "run" })

--# formatting
local null_ls = require("null-ls")

null_ls.setup({
	sources = {
		null_ls.builtins.formatting.astyle,
	},
})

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
