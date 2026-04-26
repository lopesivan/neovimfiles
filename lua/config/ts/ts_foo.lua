-- lua/config/ts_java_debug.lua
local M = {}

local function node_text(node, bufnr)
	if not node then
		return ""
	end
	local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
	return ok and txt or ""
end

-- tenta pegar o nó no cursor; se falhar, usa parser+range
local function node_at_cursor(bufnr)
	bufnr = bufnr or 0
	-- 1) API nativa (Neovim >= 0.9/0.10)
	local ok, node = pcall(vim.treesitter.get_node, { bufnr = bufnr })
	if ok and node then
		return node
	end

	-- 2) Fallback: parser -> root -> named_descendant_for_range
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1
	local okp, parser = pcall(vim.treesitter.get_parser, bufnr, "java")
	if not okp or not parser then
		return nil
	end
	local trees = parser:parse()
	if not trees or not trees[1] then
		return nil
	end
	local root = trees[1]:root()
	return root and root:named_descendant_for_range(row, col, row, col) or nil
end

local function ascend_method(node)
	while node do
		if "program" == node:type() then
			return node
		end

		-- if "field_declaration" == node:type() then
		-- 	return node
		-- end

		-- if "method_declaration" == node:type() then
		-- 	return node
		-- end

		-- if "constructor_declaration" == node:type() then
		-- 	return node
		-- end

		node = node:parent()
	end
	return nil
end

function M.get_function_fox()
	local bufnr = vim.api.nvim_get_current_buf()

	if vim.bo[bufnr].filetype ~= "java" then
		print("❌ buffer não é 'java' (filetype = " .. tostring(vim.bo[bufnr].filetype) .. ")")
		return
	end

	local node = node_at_cursor(bufnr)
	if not node then
		print("❌ Nenhum nó (verifique :TSInstall java e posicione o cursor dentro do método)")
		return
	end

	local mdef = ascend_method(node)
	if not mdef then
		print("❌ Cursor não está em um method_declaration")
		return
	end

	print("✅ method_declaration encontrado!")
	print("== Filhos do method_declaration ==")
	for child in mdef:iter_children() do
		print("  •", child:type(), "=>", node_text(child, bufnr))
	end
end

return M
