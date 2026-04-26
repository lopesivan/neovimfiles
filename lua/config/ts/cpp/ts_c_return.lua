local M = {}

local function node_text(node, bufnr)
	if not node then
		return ""
	end
	local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
	return ok and txt or ""
end

local function collapse_ws(s)
	return (s:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function node_at_cursor(bufnr)
	local ok, node = pcall(vim.treesitter.get_node, { bufnr = bufnr or 0 })
	if ok and node then
		return node
	end
	return nil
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

-- Conta quantos níveis de pointer_declarator há antes do nome
local function count_pointer_chain(decl)
	local stars = 0
	local cur = decl
	while cur do
		if cur:type() == "pointer_declarator" then
			stars = stars + 1
		end
		local inner = cur:field("declarator")
		cur = inner and inner[1] or nil
	end
	return stars
end

function M.get_return_type()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "c" then
		print("Não é C")
		return
	end

	local node = node_at_cursor(bufnr)
	if not node then
		print("Nenhum nó")
		return
	end

	-- Sobe para function_definition
	local fdef = ascend_function(node)
	if not fdef then
		print("Cursor não está em função")
		return
	end

	print(">> function_definition encontrado!")

	-- Lista TODOS os filhos diretos da function_definition
	print("Filhos da function_definition:")
	for child in fdef:iter_children() do
		print("  -", child:type(), node_text(child, bufnr))

		if "primitive_type" == child:type() then
			print("====> " .. node_text(child, bufnr))
		end
		if "storage_class_specifier" == child:type() then
			print("====> " .. node_text(child, bufnr))
		end
		if "type_qualifier" == child:type() then
			print("====> " .. node_text(child, bufnr))
		end
		if "pointer_declarator" == child:type() then
			print("====> " .. node_text(child, bufnr))
		end
		if "type_identifier" == child:type() then
			print("====> " .. node_text(child, bufnr))
		end
	end
	-- storage_class_specifier static
	--  - type_qualifier const
	--  - type_identifier wxFrame
	--  - pointer_declarator ** create_frame()
	--  - compound_statement {

	-- Pega declarações
	local spec = fdef:field("declaration_specifiers")[1]
	local decl = fdef:field("declarator")[1]

	print("spec =", spec and spec:type() or "NIL")
	print("decl =", decl and decl:type() or "NIL")

	if not spec or not decl then
		print("❌ Não encontrei type specifiers ou declarator")
		return
	end

	print("✓ Texto de retorno base:", node_text(spec, bufnr))

	-- Número de * no retorno
	local stars = count_pointer_chain(decl)

	local base = collapse_ws(node_text(spec, bufnr))
	local ret = base .. string.rep("*", stars)
	print("RETORNO =", ret)
end

return M
