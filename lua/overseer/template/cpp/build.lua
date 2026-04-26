return {
	name = "[overseer] build",
	builder = function()
		local Path = require("pathlib")
		local cwd = Path.cwd()

		-- Se Makefile existir → rodar "make"
		if cwd:child("Makefile"):exists() then
			return {
				cmd = { "make" },
			}
		end

		-- Caminho completo do arquivo fonte (ex: /home/user/main.cpp)
		local file = vim.fn.expand("%:p")

		-- Saída: ./main
		local outfile = "./" .. vim.fn.expand("%:t:r")

		-- Compilação fallback com g++
		return {
			cmd = { "g++" },
			args = { file, "-o", outfile },
		}
	end,

	desc = "build with g++/make",

	condition = {
		filetype = { "cpp" },
	},
}
