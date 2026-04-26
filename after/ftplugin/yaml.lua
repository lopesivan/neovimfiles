--# configure vim.opt_local
local set = vim.opt_local
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.wrap = false
set.smartcase = true
set.infercase = true

--# NULL_LS

local null_ls = require("null-ls")

null_ls.setup({
  sources = {
    null_ls.builtins.formatting.yamlfix,
  },
})

-- vim:set foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
