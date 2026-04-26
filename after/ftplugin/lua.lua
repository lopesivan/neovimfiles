--# configure vim.opt_local
local set = vim.opt_local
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
vim.b["surround_" .. vim.fn.char2nr("1")] = "<CMD>\r<CR>"

-- word
-- ^^^^
-- v select + S + 2
vim.b["surround_" .. vim.fn.char2nr("2")] = "<CMD>lua \r<CR>"

-- word
-- ^^^^
-- v select + S + 3
vim.b["surround_" .. vim.fn.char2nr("3")] = "print(vim.inspect(\r))"

-- word
-- ^^^^
-- v select + S + p
vim.b["surround_" .. vim.fn.char2nr("p")] = 'print("\r")'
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

-- Get luaenv version and trim whitespace
local version = vim.fn.trim(vim.fn.system("luaenv version-name"))

-- Check if the version contains 'luajit' and set variable
if version:find("luajit") then
    vim.b.myluabin = "luajit"
else
    vim.b.myluabin = "lua"
end

vim.g.projectionist_heuristics = {
    ["*.lua"] = {
        ["*.lua"] = {
            ["start"] = "luap -i {file}",
            ["make"] = string.format("%s {file}", vim.b.myluabin),
            ["run"] = string.format("lua require('config.neovim_dev').app('%s',{'{file}'})", vim.b.myluabin),
            -- ["run"] = "lua require('config.neovim_dev').app('lua',{'{file}'})",
            ["load"] = "luafile {file}",
            ["type"] = "lua",
        },
    },
}

local nmap = require("config.dispatch").nmap
nmap({ "<leader><CR>", "run", "nvim_dev Run", "lua file" })
nmap({ "r<CR>", "load", ":luafile", ":luafile" })
nmap({ "s<CR>", "start", "Lua Interativo", "Lua Interativo" })

--# :'<,'>CommentBlock
local function get_line_range_of_visual_block()
    local _, first_line, _, _ = unpack(vim.fn.getpos("'<"))
    local _, last_line, _, _ = unpack(vim.fn.getpos("'>"))
    return { first_line - 1, last_line + 1 }
end

local function comment_block(opts)
    local range = get_line_range_of_visual_block()

    vim.api.nvim_buf_set_text(0, range[1], 0, range[1], 0, { string.format("%s-[[ %s", "-", opts.args), "" })

    if range[2] >= vim.api.nvim_buf_line_count(0) then
        vim.api.nvim_buf_set_lines(0, range[2], range[2], true, { "" })
    end

    vim.api.nvim_buf_set_text(0, range[2], 0, range[2], 0, { "]]", "" })
end

vim.api.nvim_create_user_command("CommentBlock", comment_block, { nargs = "?", range = true })

_G.my_comment_block = comment_block
vim.api.nvim_set_keymap("n", "<leader>cb", "<CMD>call v:lua.my_comment_block()<CR>", { noremap = true })

--# Easy Align Delimiters                      c, f, ], ), (, "," VIRGULA, ";"
vim.g.easy_align_delimiters = {
    -- aperto -
    ["c"] = {
        ["pattern"] = "--",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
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

--# Dap ................................................................ DEBUG
local dap = require("dap")

-- Lua
dap.adapters.nlua = function(callback, config)
    callback({ type = "server", host = config.host or "127.0.0.1", port = config.port or 8086 })
end

dap.configurations.lua = {
    {
        type = "nlua",
        request = "attach",
        name = "Attach to running Neovim instance",
        host = "127.0.0.1",
        port = 8086,
    },
}


vim.keymap.set("n", "<leader>dl", function()
    require("osv").launch({ port = 8086 })
end, { buffer = buffer, desc = "OSV Launch" })

--# NULL-LS: formatting
--[[
local null_ls = require("null-ls")

local sources = {
    null_ls.builtins.formatting.stylua.with({
        extra_args = { "--config-path", vim.fn.expand("~/.config/nvim-ide/neovim-pde/stylua.toml") },
    }),
}
null_ls.setup {
    sources = sources
}
--]]
--# Deprecated ..................................................... COMMENTED

--[[  ================= Exemplo de criação de comando =================
vim.api.nvim_create_user_command(
    'Upper',
    function(opts)
        print(string.upper(opts.args))
    end,
    { nargs = 1 }
)

vim.api.nvim_create_user_command('Upper', function() end, {
    nargs = 1,
    complete = function(ArgLead, CmdLine, CursorPos)
        -- return completion candidates as a list-like table
        return { 'foo', 'bar', 'baz' }
    end,
})
]]

-- let b:surround_{char2nr("1")} = "<CMD>\r<CR>"
-- vmap <leader>1 S1
--
-- let b:surround_{char2nr("2")} = "<CMD>lua \r<CR>"
-- vmap <leader>2 S2
--
-- let b:surround_{char2nr('q')} = "\"\r\""
-- vmap <leader>q Sq

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
