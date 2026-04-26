--# configure vim.opt_local
local set = vim.opt_local

set.shiftwidth = 4
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.wrap = false
set.smartcase = true
set.infercase = true
-- set.spell       = true
set.spelllang = "pt_br"

--# vimtex
-- vim.g.loaded_targets = true
-- vim.g.vimtex_compiler_enabled = true
-- vim.g.vimtex_doc_enabled = true
-- vim.g.vimtex_imaps_enabled = true
-- vim.g.vimtex_mappings_disable = true
-- vim.g.vimtex_mappings_enabled = true
-- vim.g.vimtex_mappings_override_existing = true
-- vim.g.vimtex_motion_enabled = true
-- vim.g.vimtex_text_obj_enabled = true
-- vim.g.vimtex_text_obj_variant = true
-- vim.g.vimtex_toc_enabled = true

--# Easy Align Delimiters          d, c, <, f, ], ), (, w, _, "," VIRGULA, ";"
vim.g.easy_align_delimiters = {
    -- aperto %
    ["%"] = {
        ["pattern"] = "%",
        ["ignore_groups"] = { "String" },
        ["ignore_unmatched"] = 0,
    },
}
--# Surround
vim.b["surround_" .. vim.fn.char2nr "c"] = "\\\1command\1{\r}"
vim.b["surround_" .. vim.fn.char2nr "1"] = "<CMD>\r<CR>"
vim.b["surround_" .. vim.fn.char2nr "q"] = "\\enquote{\r}"
-- vim.b['surround_'..vim.fn.char2nr('2')]='<CMD>lua \r<CR>'
-- vim.b['surround_'..vim.fn.char2nr('3')]='print(vim.inspect(\r))'

--# Setup projectionist
vim.g.projectionist_heuristics = {
    ["*.tex"] = {
        ["*.tex"] = {
            ["build"] = "lua require('config.neovim_dev').make()",
            ["clean"] = "lua require('config.neovim_dev').make({open}'clean'{close})",
            ["show"] = "lua require('config.neovim_dev').make({open}'show'{close})",
            ["type"] = "tex",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap { "<leader><CR>", "build", "build", "build manager" }
nmap { "r<CR>", "show", "Show file" }
nmap { "<c-l>", 'clean', 'clean' }

--# CodeBlock
local function get_line_range_of_visual_block()
    local _, first_line, _, _ = unpack(vim.fn.getpos "'<")
    local _, last_line, _, _ = unpack(vim.fn.getpos "'>")
    return { first_line - 1, last_line + 1 }
end

local function code_block(opts)
    local range = get_line_range_of_visual_block()

    vim.api.nvim_buf_set_text(
        0,
        range[1],
        0,
        range[1],
        0,
        { "\\begin{flushleft}", "" }
    )

    if range[2] >= vim.api.nvim_buf_line_count(0) then
        vim.api.nvim_buf_set_lines(0, range[2], range[2], true, { "" })
    end

    vim.api.nvim_buf_set_text(
        0,
        range[2],
        0,
        range[2],
        0,
        { "\\end{flushleft}", "" }
    )
end
vim.api.nvim_create_user_command("CodeBlock", code_block, { nargs = '?', range = true })

_G.my_code_block = code_block
vim.api.nvim_set_keymap(
    "n",
    "<leader>cb",
    "<CMD>call v:lua.my_code_block()<CR>",
    { noremap = true }
)

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
