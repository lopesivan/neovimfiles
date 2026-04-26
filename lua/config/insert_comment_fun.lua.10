-- lua/config/insert_comment_fun.lua
local M = {}

-- ========================= TS helpers =========================
local function get_current_node()
	local bufnr = vim.api.nvim_get_current_buf()
	local ok_new, node = pcall(vim.treesitter.get_node, { bufnr = bufnr })
	if ok_new and node then
		return node
	end

	-- fallback compat
	local row, col = unpack(vim.api.nvim_win_get_cursor(0))
	row = row - 1
	local okp, parser = pcall(vim.treesitter.get_parser, bufnr)
	if not okp or not parser then
		return nil
	end
	local ok_parse, trees = pcall(parser.parse, parser)
	if not ok_parse or not trees or #trees == 0 then
		return nil
	end
	return trees[1]:root():named_descendant_for_range(row, col, row, col)
end

local function text_of(node, bufnr)
	if not node then
		return ""
	end
	local ok, txt = pcall(vim.treesitter.get_node_text, node, bufnr or 0)
	return ok and txt or ""
end

local function trim(s)
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end
local function collapse_ws(s)
	return (s:gsub("%s+", " "))
end

-- ========================= Guards =========================
local function nao_em_comentario()
	local node = get_current_node()
	if not node then
		return true
	end
	while node do
		local t = node:type()
		if t:find("comment") or t == "line_comment" or t == "block_comment" then
			return false
		end
		node = node:parent()
	end
	return true
end

-- sobe até nó de função em C: function_definition
local function asc_func_node(node)
	while node do
		if node:type() == "function_definition" then
			return node
		end
		node = node:parent()
	end
	return nil
end

-- ========================= C signature =========================
-- encontra identifier dentro do declarator (recursivo)
local function find_identifier(node)
	if not node then
		return nil
	end
	local t = node:type()
	if t == "identifier" then
		return node
	end
	-- alguns declarators aninham "declarator" como field
	local fld = node:field("declarator")
	if fld and fld[1] then
		local got = find_identifier(fld[1])
		if got then
			return got
		end
	end
	for ch in node:iter_children() do
		if ch:named() then
			local got = find_identifier(ch)
			if got then
				return got
			end
		end
	end
	return nil
end

local function get_c_signature(fn_node, bufnr)
	-- estrutura típica em tree-sitter-c:
	-- (function_definition
	--   declaration_specifiers   ; tipo base (ex: static inline const int)
	--   declarator               ; nome + * + params
	--   (compound_statement) ...)
	local name = "func_anon"
	local ret_type = "void"
	local params = {}

	local decl_specs = fn_node:field("declaration_specifiers")
	local declarator = fn_node:field("declarator")

	local ds = decl_specs and decl_specs[1] or nil
	local dec = declarator and declarator[1] or nil

	-- nome
	do
		local id = find_identifier(dec)
		if id then
			name = text_of(id, bufnr)
		end
	end

	-- tipo de retorno: do declaration_specifiers + ponteiros no declarator antes do id
	do
		if ds then
			ret_type = collapse_ws(trim(text_of(ds, bufnr)))
		else
			ret_type = "void"
		end

		-- conta '*' que prefixam o identificador no declarator
		if dec then
			local dec_txt = text_of(dec, bufnr)
			-- remova parênteses/params para analisar prefixo
			local head = dec_txt:gsub("%b()", "") -- remove ( ... ) brutos
			-- captura sequência de * antes do identificador final
			local stars = 0
			for _ in head:gmatch("%*") do
				stars = stars + 1
			end
			if stars > 0 then
				ret_type = ret_type .. string.rep(" *", stars)
			end
		end
		ret_type = trim(ret_type)
	end

	-- parâmetros: em 'parameters' (field do declarator) → 'parameter_list' com 'parameter_declaration' e '...'
	do
		local pfield = dec and dec:field("parameters")
		local pnode = pfield and pfield[1] or nil
		if pnode then
			for ch in pnode:iter_children() do
				if ch:named() then
					local ct = ch:type()
					if ct == "parameter_declaration" then
						-- parameter_declaration := declaration_specifiers (abstract_declarator|declarator)?
						local pds = ch:field("declaration_specifiers")
						local pdecl = ch:field("declarator")
						local ptype = pds and pds[1] and collapse_ws(trim(text_of(pds[1], bufnr))) or "any"
						local pname = "param"

						if pdecl and pdecl[1] then
							local pid = find_identifier(pdecl[1])
							if pid then
								pname = text_of(pid, bufnr)
							end

							-- Se houver * no declarator do parâmetro, anexa ao tipo
							local ptxt = text_of(pdecl[1], bufnr)
							local head = ptxt:gsub("%b()", "")
							local stars = 0
							for _ in head:gmatch("%*") do
								stars = stars + 1
							end
							if stars > 0 then
								ptype = ptype .. string.rep(" *", stars)
							end
						end

						table.insert(params, { name = pname, type = trim(ptype) })
					elseif ct == "ellipsis" then
						table.insert(params, { name = "...", type = "variadic" })
					end
				end
			end
		end
	end

	return {
		lang = "c",
		name = name,
		params = params,
		ret_type = ret_type ~= "" and ret_type or "void",
	}
end

-- ========================= Comment builder (Javadoc style for C) =========================
local function build_doc_c(sig, bufnr)
	local lines = { "/**" }
	-- título opcional vazio para edição rápida
	table.insert(lines, " * ")
	-- params
	for _, p in ipairs(sig.params) do
		if p.name == "..." then
			table.insert(lines, string.format(" * @param %s", p.name))
		else
			table.insert(lines, string.format(" * @param %s %s", p.name, p.type))
		end
	end
	-- return
	if sig.ret_type and sig.ret_type ~= "void" then
		table.insert(lines, string.format(" * @return %s", sig.ret_type))
	end
	table.insert(lines, " */")
	return lines, "/**"
end

local function acima_ja_tem(bufnr, row, first_line)
	if row == 0 then
		return false
	end
	local ok, prev = pcall(vim.api.nvim_buf_get_lines, bufnr, row - 1, row, false)
	if not ok or not prev or #prev == 0 then
		return false
	end
	return trim(prev[1]) == trim(first_line)
end

-- ========================= Entry =========================
function M.inserir_comentario_funcao()
	local bufnr = vim.api.nvim_get_current_buf()
	if vim.bo[bufnr].filetype ~= "c" then
		vim.notify("Ação limitada a arquivos C (filetype=c).", vim.log.levels.WARN)
		return
	end

	if not nao_em_comentario() then
		vim.notify("Já está dentro de um comentário", vim.log.levels.WARN)
		return
	end

	local node = get_current_node()
	if not node then
		vim.notify("Tree-sitter: nó ausente. Verifique :TSInstall c", vim.log.levels.ERROR)
		return
	end

	local fn_node = asc_func_node(node)
	if not fn_node then
		vim.notify("Posicione o cursor dentro de uma função em C.", vim.log.levels.INFO)
		return
	end

	local start_row = fn_node:range()
	local sig = get_c_signature(fn_node, bufnr)
	local block, first = build_doc_c(sig, bufnr)

	-- indent conforme a linha da função
	local line = vim.api.nvim_buf_get_lines(bufnr, start_row, start_row + 1, false)[1] or ""
	local indent = line:match("^%s+") or ""
	for i = 1, #block do
		block[i] = indent .. block[i]
	end
	table.insert(block, "") -- linha em branco entre doc e função

	if acima_ja_tem(bufnr, start_row, first) then
		vim.notify("Comentário já existe", vim.log.levels.INFO)
		return
	end

	vim.api.nvim_buf_set_lines(bufnr, start_row, start_row, false, block)
	vim.notify(string.format("Comentário inserido: %s(...)", sig.name), vim.log.levels.INFO)
end

-- opcional de debug
function M.debug_c()
	local bufnr = vim.api.nvim_get_current_buf()
	local node = get_current_node()
	if not node then
		print("node=nil")
		return
	end
	local f = asc_func_node(node)
	if not f then
		print("fora de function_definition")
		return
	end
	local sig = get_c_signature(f, bufnr)
	print("name:", sig.name, "| ret:", sig.ret_type, "| nparams:", #sig.params)
	for i, p in ipairs(sig.params) do
		print(i, p.type, p.name)
	end
end

return M
