return {
	name = "[overseer] clean",
	builder = function()
		local Path = require("pathlib")
		local cwd = Path.cwd()

		-- Se Makefile existir → rodar "make clean"
		if cwd:child("Makefile"):exists() then
			return {
				cmd = { "make" },
				args = { "clean" },
			}
		end

		-- Binário sem extensão (ex: main.cpp → main)
		local bin = vim.fn.expand("%:t:r")

		-- Caminhos dos possíveis executáveis
		local bin_path = "./" .. bin
		local aout_path = "./a.out"

		-- Lista para remover somente os que existem
		local to_remove = {}

		if Path.cwd():child(bin):exists() then
			table.insert(to_remove, bin_path)
		end

		if Path.cwd():child("a.out"):exists() then
			table.insert(to_remove, aout_path)
		end

		-- Se nada existir, retorna uma operação no-op pra não quebrar o Overseer
		if #to_remove == 0 then
			return {
				cmd = { "echo" },
				args = { "No binaries to remove" },
			}
		end

		return {
			cmd = { "rm" },
			args = to_remove,
		}
	end,

	desc = "clean with rm/make clean",

	condition = {
		filetype = { "cpp" },
	},
}
