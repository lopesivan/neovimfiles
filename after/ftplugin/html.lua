-- programa em lua
vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.textwidth = 78
vim.bo.expandtab = true
vim.bo.autoindent = true
vim.bo.infercase = true

-- vim.opt_local.foldmethod = "syntax"
-- vim.opt_local.foldcolumn = "1"
-- vim.opt_local.foldlevel = 999
-- vim.opt_local.foldminlines = 1
-- vim.opt_local.foldtext = "XMLFoldText()"
--
vim.opt_local.equalprg = "tidy -ashtml -i - 2>/dev/null"
