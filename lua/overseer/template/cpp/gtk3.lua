return {
	name = "[overseer] build gtk-3.0",
	builder = function()
		local Path = require("pathlib")
		local cwd = Path.cwd()

		-- Se Makefile existir → make
		if cwd:child("Makefile"):exists() then
			return {
				cmd = { "make" },
			}
		end

		-- Fonte
		local file = vim.fn.expand("%:p")
		local outfile = "./" .. vim.fn.expand("%:t:r")

		-- Executar pkg-config com PKG_CONFIG_PATH
		local pkg_cmd = "PKG_CONFIG_PATH=/usr/lib/x86_64-linux-gnu/pkgconfig pkg-config --cflags --libs gtkmm-3.0"
		local flags = vim.fn.systemlist(pkg_cmd)

		local args = { file, "-o", outfile, "-std=c++17" }

		if vim.v.shell_error == 0 then
			-- Adiciona as flags
			for _, line in ipairs(flags) do
				for word in line:gmatch("%S+") do
					table.insert(args, word)
				end
			end
		end

		return {
			cmd = { "g++" },
			args = args,
		}
	end,

	desc = "build with g++ gtk-3.0",

	condition = {
		filetype = { "cpp" },
	},
}
