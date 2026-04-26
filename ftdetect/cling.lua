-- cling.lua - cling
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-pde/ftdetect

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	-- group = group,
	pattern = { "*.cling" },
	callback = function()
		vim.bo.filetype = "cling"
		vim.bo.syntax = "cpp"
	end,
})
-- vim: fdm=marker:sw=4:sts=4:et
