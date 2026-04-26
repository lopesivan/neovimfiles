-- bakefile.lua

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

-- export XMLLINT_INDENT="...."
vim.env["XMLLINT_INDENT"] = "    "

vim.opt_local.fillchars = "fold: "
vim.g.xml_syntax_folding = 1
vim.opt_local.equalprg = "xmllint --format --recover - 2>/dev/null"

--# NULL_LS
local null_ls = require("null-ls")

null_ls.setup({
	sources = {
		null_ls.builtins.formatting.xmlformatter,
	},
})
