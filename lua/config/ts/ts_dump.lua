-- lua/config/ts_dump.lua
local M = {}
local ts = vim.treesitter

local function get_root(bufnr, lang)
	bufnr = bufnr or vim.api.nvim_get_current_buf()
	local parser = ts.get_parser(bufnr, lang) -- lang pode ser nil (detecta pelo ft)
	local tree = parser:parse()[1]
	return tree:root(), bufnr
end

local function node_range_s(node)
	local sr, sc, er, ec = node:range()
	return string.format("[%d, %d] - [%d, %d]", sr, sc, er, ec)
end

local function get_text(bufnr, node)
	return vim.treesitter.get_node_text(node, bufnr)
end

-- ============= 1) DUMP GERAL DA ÁRVORE → CLIPBOARD =================
local function dump_node(bufnr, node, indent)
	indent = indent or ""
	local line = indent .. "(" .. node:type() .. " ; " .. node_range_s(node)
	-- Mostra alguns fields comuns se existirem (name, type, parameters, body)
	local known_fields = { "name", "type", "parameters", "body" }
	for _, f in ipairs(known_fields) do
		local arr = node:field(f)
		if arr and arr[1] then
			line = line .. "\n" .. indent .. "  " .. f .. ": (" .. arr[1]:type() .. ") ; " .. node_range_s(arr[1])
		end
	end
	local lines = { line }
	-- Filhos nomeados
	local cnt = node:named_child_count()
	for i = 0, cnt - 1 do
		local child = node:named_child(i)
		local sub = dump_node(bufnr, child, indent .. "  ")
		for _, l in ipairs(sub) do
			table.insert(lines, l)
		end
	end
	-- Fecha visualmente
	if indent == "" then
		table.insert(lines, ")")
	end
	return lines
end

function M.dump_tree_to_clipboard(lang)
	local root, bufnr = get_root(nil, lang) -- lang: "java", "c", "cpp", etc (opcional)
	local lines = dump_node(bufnr, root, "")
	local out = table.concat(lines, "\n")
	-- Copia para clipboard (+ e *)
	vim.fn.setreg("+", out)
	pcall(function()
		vim.fn.setreg("*", out)
	end)
	vim.notify("Árvore Tree-sitter copiada para o clipboard (+/*)", vim.log.levels.INFO)
	return out
end

-- ============= 2) JAVA: MÉTODOS/CTORS → VARIÁVEL + CLIPBOARD (JSON) =========
local function collect_java_params(bufnr, params_node)
	local params = {}
	if not params_node then
		return params
	end
	local n = params_node:named_child_count()
	for i = 0, n - 1 do
		local ch = params_node:named_child(i)
		local t = ch:type()
		if t == "formal_parameter" or t == "receiver_parameter" then
			local type_node = ch:field("type")[1] -- pode ser array/qualificado
			local name_node = ch:field("name")[1] -- identifier
			local ptype = type_node and get_text(bufnr, type_node) or "any"
			local pname = name_node and get_text(bufnr, name_node) or "param"
			table.insert(params, { name = pname, type = ptype })
		end
	end
	return params
end

local function collect_java_methods(bufnr, root)
	local Query = vim.treesitter.query
	-- Captura nós de método e construtor; iteramos e depois lemos fields
	local q = Query.parse(
		"java",
		[[
    (method_declaration) @m
    (constructor_declaration) @c
  ]]
	)
	local out = { methods = {}, ctors = {} }
	for id, node in q:iter_captures(root, bufnr, 0, -1) do
		local cap = q.captures[id] -- "m" ou "c"
		local is_ctor = (cap == "c")
		local name_node = node:field("name")[1]
		local name = name_node and get_text(bufnr, name_node) or "função_anônima"

		local params_node = node:field("parameters")[1]
		local params = collect_java_params(bufnr, params_node)

		local ret = ""
		if not is_ctor then
			local type_node = node:field("type")[1]
			ret = type_node and get_text(bufnr, type_node) or "any"
		end

		local item = {
			range = { node:range() }, -- {sr, sc, er, ec}
			name = name,
			params = params,
			return_type = ret,
		}
		if is_ctor then
			table.insert(out.ctors, item)
		else
			table.insert(out.methods, item)
		end
	end
	return out
end

function M.java_methods_to_clipboard()
	local root, bufnr = get_root(nil, "java")
	local data = collect_java_methods(bufnr, root)
	-- Guarda numa variável global (pode inspecionar com :lua =_G.TS_JAVA_METHODS)
	_G.TS_JAVA_METHODS = data
	-- Copia como JSON
	local json = vim.json and vim.json.encode(data) or vim.fn.json_encode(data)
	vim.fn.setreg("+", json)
	pcall(function()
		vim.fn.setreg("*", json)
	end)
	vim.notify(
		"Métodos/Construtores Java (JSON) copiados para o clipboard e salvos em _G.TS_JAVA_METHODS",
		vim.log.levels.INFO
	)
	return data
end

return M
