-- lua/config/ts_c_sig.lua
local M = {}

-- ---------- helpers básicos ----------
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

local function cursor_node(bufnr)
	local ok, node = pcall(vim.treesitter.get_node, { bufnr = bufnr or 0 })
	if ok and node then
		return node
	end
	bufnr = bufnr or 0
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1
	local okp, parser = pcall(vim.treesitter.get_parser, bufnr, "c")
	if not okp or not parser then
		return nil
	end
	local trees = parser:parse()
	if not trees or not trees[1] then
		return nil
	end
	return trees[1]:root():named_descendant_for_range(row, col, row, col)
end

local function ascend_function_definition(node)
	while node do
		if node:type() == "function_definition" then
			return node
		end
		node = node:parent()
	end
	return nil
end

-- ---------- navegação no declarator ----------
-- percorre a cadeia field("declarator") contando pointer_declarator (retorno/params)
local function count_pointer_chain(node)
	local n, cur = 0, node
	while cur do
		if cur:type() == "pointer_declarator" then
			n = n + 1
		end
		local fld = cur:field("declarator")
		cur = (fld and fld[1]) or nil
	end
	return n
end

-- encontra o identifier ao longo da mesma cadeia
local function find_identifier_chain(node)
	local cur = node
	while cur do
		if cur:type() == "identifier" then
			return cur
		end
		local fld = cur:field("declarator")
		if fld and fld[1] then
			cur = fld[1]
		else
			-- casos mais exóticos
			for ch in cur:iter_children() do
				if ch:named() then
					local got = find_identifier_chain(ch)
					if got then
						return got
					end
				end
			end
			break
		end
	end
	return nil
end

-- coleta o "base type" completo de um parameter_declaration ANTES do declarator,
-- preservando type_qualifier (const/volatile/restrict), signed/unsigned, struct/union, etc.
local function param_base_type_text(param_decl_node, bufnr)
	local parts = {}
	for ch in param_decl_node:iter_children() do
		local t = ch:type()
		if t == "declarator" or t == "abstract_declarator" then
			break
		end
		if ch:named() then
			table.insert(parts, node_text(ch, bufnr))
		end
	end
	return collapse_ws(table.concat(parts, " "))
end

-- ---------- núcleo: extrai (ret_t, fname, args[]) ----------
local function extract_c_signature_vars()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "c" then
		return nil, nil, nil, "filetype não é 'c'"
	end

	local n = cursor_node(bufnr)
	if not n then
		return nil, nil, nil, "sem nó no cursor"
	end

	local fdef = ascend_function_definition(n)
	if not fdef then
		return nil, nil, nil, "fora de function_definition"
	end

	-- retorno: specifiers + * do declarator
	local decl_specs = fdef:field("declaration_specifiers")[1] or fdef:field("type")[1]
	local fdecl = fdef:field("declarator")[1]

	-- nome
	local fname = "func_anon"
	do
		local id = find_identifier_chain(fdecl)
		if id then
			fname = node_text(id, bufnr)
		end
	end

	-- retorno (sem espaço antes das estrelas)
	local ret_t = "void"
	do
		local base = decl_specs and collapse_ws(node_text(decl_specs, bufnr)) or "void"
		local stars = count_pointer_chain(fdecl)
		ret_t = base .. (stars > 0 and string.rep("*", stars) or "")
	end

	-- parâmetros
	local args = {}
	do
		local pfield = fdecl and fdecl:field("parameters")
		local params = pfield and pfield[1] or nil
		if params then
			for ch in params:iter_children() do
				if ch:named() then
					if ch:type() == "parameter_declaration" then
						local base = param_base_type_text(ch, bufnr) -- mantém const/volatile/restrict etc.
						local pdecl = ch:field("declarator")[1]
						local pname = "param"
						local stars = 0
						if pdecl then
							local pid = find_identifier_chain(pdecl)
							if pid then
								pname = node_text(pid, bufnr)
							end
							stars = count_pointer_chain(pdecl)
						end
						-- nos parâmetros: espaço antes das estrelas; estrelas coladas entre si
						local star_str = (stars > 0) and (" " .. string.rep("*", stars)) or ""
						local typ = collapse_ws(base .. star_str)
						table.insert(args, { type = typ, name = pname })
					elseif ch:type() == "ellipsis" then
						table.insert(args, { type = "...", name = "" })
					end
				end
			end
		end
	end

	return ret_t, fname, args
end

-- ---------- impressão no formato exigido ----------
function M.print_c_sig_pretty()
	local ret_t, fname, args, err = extract_c_signature_vars()
	if err then
		print("erro:", err)
		return
	end
	local parts = {}
	for _, p in ipairs(args or {}) do
		if p.type == "..." then
			table.insert(parts, "...")
		else
			table.insert(parts, string.format("%s %s", p.type, p.name))
		end
	end
	print("return:", ret_t)
	print("name  :", fname)
	print("args  :", table.concat(parts, ", "))
end

-- (se quiser usar as 3 variáveis diretamente)
function M.c_signature_vars()
	return extract_c_signature_vars()
end

return M
