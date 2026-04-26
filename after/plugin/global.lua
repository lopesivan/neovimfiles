-- global.lua

------------------------------------------------------------------------------
-- funciona perfeitamente:
--
-- vim.cmd([[
-- nmenu Copilot.LoadCopilotChat  :Lazy load CopilotChat.nvim
-- nmenu Copilot.Loadcopilot      :Lazy load copilot.vim
-- nmenu Copilot.panel            :Copilot panel
-- nmenu Copilot.panel            :Copilot log
-- ]])

-- vim.api.nvim_set_keymap("n", "<F12>", "<Cmd>call Menu2Quick('Copilot', 'n')<CR>", { noremap = true, silent = true })

------------------------------------------------------------------------------


-- vim.keymap.set("n", "<F2>", function()
-- 	require("config.ts_foo").get_function_fox()
-- end, { desc = "teste" })

------------------------------------------------------------------------------
-- vim.keymap.set("n", "<leader>xc", function()
-- 	require("config.insert_comment_fun").inserir_comentario_funcao()
-- end, { desc = "Inserir comentário com nome/parametros" })

-- vim.keymap.set("n", "<leader>xc", function()
-- 	require("config.ts_util").ts_funx()
-- end, { desc = "teste" })

-- resultado direto:

-- vim.keymap.set("n", "<leader>xc", function()
-- 	require("config.insert_comment_fun").inserir_comentario_funcao()
-- end, { desc = "Inserir comentário Javadoc para função (C)" })

-- vim.keymap.set("n", "<F2>", function()
-- 	require("config.ts_c_return").get_return_type()
-- end, { desc = "C TS: assinatura (final)" })

-- vim.keymap.set("n", "<F2>", function()
-- 	require("config.ts_c_args").get_function_args()
-- end, { desc = "Mostrar argumentos da função (C)" })
-------------------------------------------------------------------

---
-- vim.keymap.set("n", "<F2>", function()
-- 	require("config.ts_c_name").get_function_name()
-- end, { desc = "Mostrar nome da função (Tree-sitter)" })

-- TRACE passo a passo
-- vim.keymap.set("n", "<F3>", function()
-- 	require("config.ts_c_sig").print_c_sig_debug()
-- end, { desc = "C TS: assinatura (TRACE)" })
--
-- vim.keymap.set("n", "<leader>kk", function()
-- 	local ts_utils = require("nvim-treesitter.ts_utils")
-- 	local node = ts_utils.get_node_at_cursor()
-- 	if not node then
-- 		print("No node under cursor")
-- 		return
-- 	end
-- 	print("Node: " .. node:type())

-- 	local parent = node:parent()
-- 	while parent do
-- 		print(" ↑ " .. parent:type())
-- 		parent = parent:parent()
-- 	end
-- end, { desc = "TS node debug" })

-- vim.keymap.set("n", "<leader>xd", function()
-- 	require("config.insert_comment_fun").debug_cpp_type()
-- 	-- require("config.insert_comment_fun").debug()
-- end, { desc = "Inserir comentário com nome/parametros" })
-- vim.keymap.set("n", "<leader>xt1", function()
-- 	require("config.ts_dump").dump_tree_to_clipboard("java")
-- end, { desc = "TS: dump da árvore atual para o clipboard" })

-- vim.keymap.set("n", "<leader>xt2", function()
-- 	require("config.ts_dump").java_methods_to_clipboard()
-- end, { desc = "TS: extrai métodos/construtores (Java) para clipboard/variável" })
