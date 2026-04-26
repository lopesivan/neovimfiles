-- lua/config/ts_protos.lua
local M = {}

local trim = vim.trim or function(s)
	return (s:gsub("^%s+", ""):gsub("%s+$", ""))
end

local function get_text(node, bufnr)
	return vim.treesitter.get_node_text(node, bufnr)
end

-- DFS: encontra o primeiro descendente cujo tipo esteja em 'wanted' (set de strings)
local function first_descendant_of_type(node, wanted)
	if not node then
		return nil
	end
	if wanted[node:type()] then
		return node
	end
	for i = 0, node:named_child_count() - 1 do
		local got = first_descendant_of_type(node:named_child(i), wanted)
		if got then
			return got
		end
	end
	return nil
end

-- todos os filhos NOMEADOS de certo tipo (um nível)
local function named_children_of_type(node, t)
	local out = {}
	if not node then
		return out
	end
	for i = 0, node:named_child_count() - 1 do
		local ch = node:named_child(i)
		if ch:type() == t then
			table.insert(out, ch)
		end
	end
	return out
end

-- encontra um identifier em qualquer profundidade
local function find_identifier(node, bufnr)
	local name
	local function dfs(n)
		if n:type() == "identifier" then
			name = get_text(n, bufnr)
			return true
		end
		for i = 0, n:named_child_count() - 1 do
			if dfs(n:named_child(i)) then
				return true
			end
		end
		return false
	end
	dfs(node)
	return name
end

-- extrai nome e protótipo de um function_definition
local function extract_function_signature(func_node, bufnr, opts)
	opts = opts or {}
	local ret_node = first_descendant_of_type(func_node, { declaration_specifiers = true })
	local ret = ret_node and trim(get_text(ret_node, bufnr)) or ""

	-- pula se pediu para ignorar static
	if opts.skip_static and ret:match("^%s*static[%s%z]") then
		return nil
	end

	-- no grammar de C: function_definition -> declaration_specifiers? declarator ...
	local top_decl = first_descendant_of_type(func_node, { declarator = true })
	if not top_decl then
		return nil
	end

	-- dentro do declarator, queremos o function_declarator (pode estar aninhado)
	local fdecl = first_descendant_of_type(top_decl, { function_declarator = true }) or top_decl

	-- o "declarator" (ident/pointer_declarator/...) que contém o nome
	local decl = first_descendant_of_type(fdecl, { declarator = true, pointer_declarator = true }) or fdecl
	if not decl then
		return nil
	end

	local name = find_identifier(decl, bufnr)
	if not name or name == "" then
		return nil
	end

	-- parâmetros
	local params = {}
	local plist = first_descendant_of_type(fdecl, { parameter_list = true })
	if plist then
		-- pegar os parameter_declaration nomeados
		for _, p in ipairs(named_children_of_type(plist, "parameter_declaration")) do
			table.insert(params, trim(get_text(p, bufnr)))
		end
		-- detectar "..." (ellipsis) entre os filhos NÃO nomeados
		for i = 0, plist:child_count() - 1 do
			local ch = plist:child(i)
			if ch and ch:type() == "..." then
				table.insert(params, "...")
			end
		end
	else
		-- pode ser protótipo sem parâmetros explícitos (p.ex. foo())
		-- se não achamos nada, manter vazio; header costuma usar void
		-- mas não forçamos: quem quiser, pode pós-processar
	end

	-- pointer/qualifiers grudados ao name (ex: "*", "(* const)")
	local decl_text = trim(get_text(decl, bufnr))
	local safe = name:gsub("(%W)", "%%%1")
	-- substitui SOMENTE a ocorrência do identifier por espaço para sobrar o entorno
	local around = trim((decl_text:gsub("%f[%w_]" .. safe .. "%f[^%w_]", " ")))
	local pointer_part = ""
	if around ~= "" and around ~= decl_text then
		pointer_part = " " .. around
	end

	-- opcional: extern
	if opts.extern then
		if ret == "" then
			ret = "extern"
		else
			ret = "extern " .. ret
		end
	end

	-- monta a assinatura
	local proto = trim(table.concat({
		ret ~= "" and ret or "/*ret?*/",
		pointer_part,
		" ",
		name,
		"(" .. table.concat(params, ", ") .. ")",
		";",
	}))

	return { name = name, proto = proto }
end

function M.generate_prototypes(opts)
	opts = opts or {}
	local bufnr = opts.bufnr or vim.api.nvim_get_current_buf()

	-- garante parser de C
	local ok, parser = pcall(vim.treesitter.get_parser, bufnr, "c")
	if not ok then
		vim.notify("Tree-sitter 'c' não disponível. Rode :TSInstall c", vim.log.levels.ERROR)
		return
	end

	local tree = parser:parse()[1]
	if not tree then
		vim.notify("Não foi possível parsear o buffer atual.", vim.log.levels.ERROR)
		return
	end
	local root = tree:root()

	local protos = {}

	-- percorre a árvore e encontra function_definition
	local function walk(node)
		if node:type() == "function_definition" then
			local sig = extract_function_signature(node, bufnr, opts)
			if sig then
				table.insert(protos, sig)
			end
		end
		for i = 0, node:named_child_count() - 1 do
			walk(node:named_child(i))
		end
	end
	walk(root)

	if #protos == 0 then
		vim.notify(
			"Nenhuma definição de função encontrada (confira se este arquivo .c tem funções).",
			vim.log.levels.WARN
		)
	end

	-- ordena por nome se pedido
	if opts.sort_by_name then
		table.sort(protos, function(a, b)
			return a.name < b.name
		end)
	end

	-- abre um novo buffer com os protótipos
	local lines = { "/* === Gerado por :TSGenProtos === */" }
	for _, s in ipairs(protos) do
		table.insert(lines, s.proto)
	end

	local out_name = opts.out or "prototypes.h"
	local out_buf = vim.api.nvim_create_buf(true, false) -- listed, normal
	vim.api.nvim_buf_set_name(out_buf, out_name)
	vim.api.nvim_buf_set_lines(out_buf, 0, -1, false, lines)
	vim.api.nvim_set_current_buf(out_buf)

	vim.notify(("Gerado %d protótipo(s) em %s"):format(#protos, out_name))
end

-- Comando: :TSGenProtos [arquivo]
vim.api.nvim_create_user_command("TSGenProtos", function(args)
	require("config.ts_protos").generate_prototypes({
		out = args.args ~= "" and args.args or nil,
		extern = false, -- mude para true se quiser prefixar 'extern'
		skip_static = false, -- true para pular funções 'static'
		sort_by_name = false, -- true para ordenar alfabeticamente
	})
end, { nargs = "?", complete = "file" })

return M
