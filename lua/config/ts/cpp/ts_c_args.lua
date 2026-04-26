-- lua/config/ts_c_args.lua
local M = {}

local function node_text(node, bufnr)
	if not node then
		return ""
	end
	local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
	return ok and txt or ""
end

local function node_at_cursor(bufnr)
	local ok, node = pcall(vim.treesitter.get_node, { bufnr = bufnr or 0 })
	return ok and node or nil
end

local function ascend_function(node)
	while node do
		if node:type() == "function_definition" then
			return node
		end
		node = node:parent()
	end
	return nil
end

function M.get_function_args()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "c" then
		print("Não é C")
		return
	end

	local node = node_at_cursor(bufnr)
	local fdef = node and ascend_function(node)
	if not fdef then
		print("Cursor não está em função")
		return
	end

	-- ✅ Debug que você pediu:
	print("== DEBUG: filhos de function_definition ==")
	for child in fdef:iter_children() do
		print("  •", child:type(), "=>", node_text(child, bufnr))
	end

	-- Agora procuramos "declarator" → "function_declarator" → "parameters"
	local decl = fdef:field("declarator")[1]
	if not decl then
		print("Sem declarator")
		return
	end

	-- Pode estar aninhado em pointer_declarator → function_declarator
	local func_decl = decl
	while func_decl and func_decl:type() ~= "function_declarator" do
		local inner = func_decl:field("declarator")[1]
		func_decl = inner
	end

	if not func_decl then
		print("Sem function_declarator")
		return
	end

	local params = func_decl:field("parameters")[1]
	if not params then
		print("Sem parâmetros (talvez void)")
		return
	end

	local args = {}
	for child in params:iter_children() do
		print("====> " .. node_text(child, bufnr))
		if "parameter_declaration" == child:type() then
			table.insert(args, node_text(child, bufnr))
		end
	end

	print("== ARGUMENTOS ==")
	if #args == 0 then
		print(" (nenhum)")
	else
		print(table.concat(args, ", "))
	end
end

return M
