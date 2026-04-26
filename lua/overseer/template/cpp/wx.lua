return {
	name = "[overseer] build wxWidgets",
	builder = function()
		-- Verifica se wx-config existe
		if vim.fn.executable("wx-config") ~= 1 then
			return {
				cmd = { "echo" },
				args = { "Erro: wx-config não encontrado no PATH" },
			}
		end

		-- Arquivo fonte completo (ex: /home/user/projeto/main.cpp)
		local file = vim.fn.expand("%:p")

		-- Nome do binário: ./main (sem extensão, apenas o nome do arquivo)
		local outfile = "./" .. vim.fn.expand("%:t:r")

		-- Escapar caminhos para shell (caso tenham espaços)
		local file_esc = vim.fn.shellescape(file)
		local outfile_esc = vim.fn.shellescape(outfile)

		-- Montar linha de comando:
		-- g++ $(wx-config --cxxflags) file -o outfile $(wx-config --libs)
		local cmdline = string.format("g++ $(wx-config --cxxflags) %s -o %s $(wx-config --libs)", file_esc, outfile_esc)

		-- Usamos 'sh -c' para poder usar $(...) na linha de comando
		return {
			cmd = { "sh" },
			args = { "-c", cmdline },
			-- Se quiser, pode ativar quickfix:
			-- components = { { "on_output_quickfix", open = true }, "default" },
		}
	end,

	desc = "build wxWidgets app com g++/wx-config",

	condition = {
		filetype = { "cpp" },
	},
}
