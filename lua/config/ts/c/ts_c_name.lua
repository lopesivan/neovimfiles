-- lua/config/ts_c_name.lua
local M = {}

-- obtém o texto do nó
local function node_text(node, bufnr)
	if not node then
		return ""
	end
	local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
	return ok and txt or ""
end

-- tenta pegar o nó sob o cursor
local function node_at_cursor(bufnr)
	local ok, node = pcall(vim.treesitter.get_node, { bufnr = bufnr or 0 })
	if ok and node then
		return node
	end
	return nil
end

-- sobe até encontrar um function_definition
local function ascend_function(node)
	while node do
		if node:type() == "function_definition" then
			return node
		end
		node = node:parent()
	end
	return nil
end

-- percorre o declarator para encontrar o node "identifier" (nome)
local function find_identifier_in_declarator(node)
	if not node then
		return nil
	end
	if node:type() == "identifier" then
		return node
	end

	-- desce por declarator primeiro (padrão TS)
	local decl = node:field("declarator")
	if decl and decl[1] then
		local id = find_identifier_in_declarator(decl[1])
		if id then
			return id
		end
	end

	-- fallback: percorre filhos
	for child in node:iter_children() do
		if child:named() then
			local id = find_identifier_in_declarator(child)
			if id then
				return id
			end
		end
	end

	return nil
end

function M.get_function_name()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "c" then
		print("Arquivo não é C")
		return
	end

	local node = node_at_cursor(bufnr)
	if not node then
		print("Nenhum node válido no cursor")
		return
	end

	local fdef = ascend_function(node)
	if not fdef then
		print("Cursor não está em uma função")
		return
	end

	-- em C TS grammar: function_definition → declaration_specifiers declarator body
	local declarator = fdef:field("declarator")[1]
	if not declarator then
		print("Não encontrei declarator da função")
		return
	end

	local id = find_identifier_in_declarator(declarator)
	if not id then
		print("Não encontrei o nome da função")
		return
	end

	print(node_text(id, bufnr))
end

return M
