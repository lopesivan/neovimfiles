-- clang_format_selector.lua
-- ============================================================================
-- Seletor de Templates .clang-format usando Telescope
-- ============================================================================
-- Uso: :lua require('clang_format_selector').select_template()
-- ============================================================================

local M = {}

local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")
local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local sorters = require("telescope.sorters")
local dropdown = require("telescope.themes").get_dropdown()

-- ----------------------------------------------------------------------------
-- Função principal: Seleciona e copia o template escolhido
-- ----------------------------------------------------------------------------
local function select_and_copy_template(prompt_bufnr)
	local selected = action_state.get_selected_entry()
	actions.close(prompt_bufnr)

	if not selected then
		vim.notify("Nenhum template selecionado", vim.log.levels.WARN)
		return
	end

	local template_name = selected[1]
	local config_path = vim.fn.stdpath("config")
	local template_dir = config_path .. "/templates/clang-format"
	local source_file = template_dir .. "/" .. template_name
	local target_file = vim.fn.getcwd() .. "/.clang-format"

	-- Verificar se o arquivo fonte existe
	if vim.fn.filereadable(source_file) == 0 then
		vim.notify(
			string.format("Template '%s' não encontrado em %s", template_name, template_dir),
			vim.log.levels.ERROR
		)
		return
	end

	-- Verificar se já existe .clang-format no diretório atual
	if vim.fn.filereadable(target_file) == 1 then
		local choice = vim.fn.confirm(".clang-format já existe. Substituir?", "&Sim\n&Não\n&Visualizar Diff", 2)

		if choice == 2 then
			vim.notify("Operação cancelada", vim.log.levels.INFO)
			return
		elseif choice == 3 then
			-- Mostrar diff antes de substituir
			vim.cmd(string.format("vertical diffsplit %s", source_file))
			return
		end
	end

	-- Copiar o arquivo
	local success = vim.fn.writefile(vim.fn.readfile(source_file), target_file)

	if success == 0 then
		vim.notify(string.format("Template '%s' copiado para %s", template_name, target_file), vim.log.levels.INFO)

		-- Perguntar se quer abrir o arquivo
		local open_choice = vim.fn.confirm("Deseja abrir o .clang-format?", "&Sim\n&Não", 1)

		if open_choice == 1 then
			vim.cmd("edit " .. target_file)
		end
	else
		vim.notify("Erro ao copiar template", vim.log.levels.ERROR)
	end
end

-- ----------------------------------------------------------------------------
-- Função auxiliar: Lista os templates disponíveis
-- ----------------------------------------------------------------------------
local function get_template_files()
	local config_path = vim.fn.stdpath("config")
	local template_dir = config_path .. "/templates/clang-format"

	-- Verificar se o diretório existe
	if vim.fn.isdirectory(template_dir) == 0 then
		vim.notify(string.format("Diretório não encontrado: %s", template_dir), vim.log.levels.ERROR)
		return {}
	end

	-- Listar arquivos no diretório
	local files = vim.fn.readdir(template_dir)

	-- Filtrar apenas arquivos (não diretórios)
	local template_files = {}
	for _, file in ipairs(files) do
		local full_path = template_dir .. "/" .. file
		if vim.fn.isdirectory(full_path) == 0 then
			table.insert(template_files, file)
		end
	end

	if #template_files == 0 then
		vim.notify("Nenhum template encontrado em " .. template_dir, vim.log.levels.WARN)
	end

	return template_files
end

-- ----------------------------------------------------------------------------
-- Função auxiliar: Preview do conteúdo do template
-- ----------------------------------------------------------------------------
local function preview_template(entry, bufnr)
	local config_path = vim.fn.stdpath("config")
	local template_dir = config_path .. "/templates/clang-format"
	local file_path = template_dir .. "/" .. entry.value

	if vim.fn.filereadable(file_path) == 1 then
		local lines = vim.fn.readfile(file_path)
		vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
		vim.api.nvim_buf_set_option(bufnr, "filetype", "yaml")
	end
end

-- ----------------------------------------------------------------------------
-- Função principal exportada
-- ----------------------------------------------------------------------------
function M.select_template()
	local template_files = get_template_files()

	if #template_files == 0 then
		return
	end

	local opts = {
		prompt_title = "Selecione um template .clang-format",
		finder = finders.new_table(template_files),
		sorter = sorters.get_generic_fuzzy_sorter({}),
		previewer = require("telescope.previewers").new_buffer_previewer({
			title = "Preview",
			define_preview = function(self, entry)
				preview_template(entry, self.state.bufnr)
			end,
		}),
		attach_mappings = function(prompt_bufnr, map)
			map("i", "<CR>", select_and_copy_template)
			map("n", "<CR>", select_and_copy_template)
			return true
		end,
	}

	local clang_format_picker = pickers.new(dropdown, opts)
	clang_format_picker:find()
end

-- ----------------------------------------------------------------------------
-- Comando Vim para facilitar o uso
-- ----------------------------------------------------------------------------
vim.api.nvim_create_user_command("ClangFormatSelect", function()
	M.select_template()
end, { desc = "Selecionar template .clang-format" })

return M

-- -- Opção 1: Via comando
-- :ClangFormatSelect

-- -- Opção 2: Via Lua
-- :lua require('clang_format_selector').select_template()

-- -- Opção 3: Criar um keybinding no init.lua
-- vim.keymap.set('n', '<leader>cf',
--     function() require('clang_format_selector').select_template() end,
--     { desc = "Selecionar .clang-format" })
