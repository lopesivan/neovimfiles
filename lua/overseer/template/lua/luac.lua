return {
	name = "[overseer] luac",
	builder = function()
		local file = vim.fn.expand("%:p")
		return {
			cmd = { "luac" },
			args = { file },
			cwd = vim.fn.getcwd(),
			components = { { "on_complete_notify" }, "default" },
		}
	end,
	condition = {
		filetype = { "lua" },
	},
}
