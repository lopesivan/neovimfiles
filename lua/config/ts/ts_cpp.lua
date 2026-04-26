-- lua/config/ts_cpp.lua
--
local M = {}

local ts = vim.treesitter

local function node_text(node, bufnr)
	return vim.treesitter.get_node_text(node, bufnr)
end

local function node_at_cursor(bufnr)
	local win = vim.api.nvim_get_current_win()
	local row, col = unpack(vim.api.nvim_win_get_cursor(win))
	row = row - 1
	local parser = ts.get_parser(bufnr, "cpp")
	local tree = parser:parse()[1]
	local root = tree:root()
	return root:named_descendant_for_range(row, col, row, col)
end

local function ascend_function(node)
	while node do
		local node_type = node:type()
		if node_type == "function_definition" or node_type == "template_function" then
			return node
		end
		node = node:parent()
	end
	return nil
end

--- Extrai qualificadores (const, constexpr, static, virtual, etc.)
local function extract_qualifiers(fdef, bufnr)
	local qualifiers = {}
	
	-- Busca por storage_class_specifier (static, extern, etc.)
	for child in fdef:iter_children() do
		local child_type = child:type()
		if child_type == "storage_class_specifier" 
			or child_type == "type_qualifier"
			or child_type == "virtual_specifier"
			or child_type == "explicit_function_specifier" then
			table.insert(qualifiers, node_text(child, bufnr))
		end
	end
	
	return qualifiers
end

--- Extrai modificadores const/noexcept após os parâmetros
local function extract_trailing_qualifiers(func_decl, bufnr)
	local trailing = {}
	
	if not func_decl then return trailing end
	
	-- Busca irmãos após function_declarator
	local parent = func_decl:parent()
	if not parent then return trailing end
	
	local found_params = false
	for child in parent:iter_children() do
		if child == func_decl then
			found_params = true
		elseif found_params then
			local child_type = child:type()
			if child_type == "type_qualifier" or 
			   child_type == "noexcept" or
			   child_type == "throw_specifier" then
				table.insert(trailing, node_text(child, bufnr))
			end
		end
	end
	
	return trailing
end

--- Verifica se é um construtor ou destrutor
local function is_constructor_or_destructor(func_name, class_context)
	if not class_context then return false, false end
	
	local is_constructor = func_name == class_context
	local is_destructor = func_name:match("^~" .. class_context)
	
	return is_constructor, is_destructor
end

--- Tenta encontrar o contexto de classe (se a função é método)
local function get_class_context(node)
	while node do
		if node:type() == "class_specifier" or node:type() == "struct_specifier" then
			local name_node = node:field("name")[1]
			if name_node then
				return vim.treesitter.get_node_text(name_node, 0)
			end
		end
		node = node:parent()
	end
	return nil
end

--- Retorna informações sobre a função C++ na qual o cursor está
local function get_current_function_info(bufnr)
	bufnr = bufnr or vim.api.nvim_get_current_buf()

	if vim.bo[bufnr].filetype ~= "cpp" then
		vim.notify("Buffer atual não é C++", vim.log.levels.WARN)
		return nil
	end

	local node = node_at_cursor(bufnr)
	local fdef = node and ascend_function(node)
	if not fdef then
		vim.notify("Cursor não está dentro de uma função", vim.log.levels.WARN)
		return nil
	end

	-- Extrai qualificadores (static, virtual, etc.)
	local qualifiers = extract_qualifiers(fdef, bufnr)
	
	-- Contexto de classe (para métodos)
	local class_context = get_class_context(fdef)

	----------------------------------------------------------------
	-- 1) Tipo de retorno (tipo base)
	----------------------------------------------------------------
	local type_node = fdef:field("type")[1]
	local return_type = type_node and node_text(type_node, bufnr) or "void"

	----------------------------------------------------------------
	-- 2) declarator → function_declarator
	----------------------------------------------------------------
	local decl = fdef:field("declarator")[1]
	if not decl then
		vim.notify("Sem declarator no function_definition", vim.log.levels.WARN)
		return nil
	end

	----------------------------------------------------------------
	-- 2.1) Contar ponteiros e referências no caminho
	--     Ex.: int *f(void); ou int &f(void);
	----------------------------------------------------------------
	do
		local walk = decl
		local pointer_ref = ""

		while walk and walk:type() ~= "function_declarator" do
			if walk:type() == "pointer_declarator" then
				pointer_ref = pointer_ref .. "*"
			elseif walk:type() == "reference_declarator" then
				pointer_ref = pointer_ref .. "&"
			end
			walk = walk:field("declarator")[1]
		end

		if #pointer_ref > 0 then
			return_type = return_type .. " " .. pointer_ref
		end
	end

	----------------------------------------------------------------
	-- 2.2) Encontrar o function_declarator
	----------------------------------------------------------------
	local func_decl = decl
	while func_decl and func_decl:type() ~= "function_declarator" do
		local inner = func_decl:field("declarator")[1]
		func_decl = inner
	end

	if not func_decl then
		vim.notify("Sem function_declarator aninhado", vim.log.levels.WARN)
		return nil
	end

	-- 3) Nome da função (pode incluir escopo: Class::method)
	local name_node = func_decl:field("declarator")[1]
	local func_name = name_node and node_text(name_node, bufnr) or "<anon>"
	
	-- Extrai apenas o nome se tiver escopo qualificado
	local simple_name = func_name:match("::([^:]+)$") or func_name

	-- 4) Parâmetros
	local params_node = func_decl:field("parameters")[1]
	local params = {}

	if params_node then
		for child in params_node:iter_children() do
			local child_type = child:type()
			if child_type == "parameter_declaration" or 
			   child_type == "optional_parameter_declaration" or
			   child_type == "variadic_parameter_declaration" then
				table.insert(params, node_text(child, bufnr))
			end
		end
	end
	
	-- 5) Qualificadores após parâmetros (const, noexcept, etc.)
	local trailing_qualifiers = extract_trailing_qualifiers(func_decl, bufnr)
	
	-- 6) Verifica se é construtor/destrutor
	local is_ctor, is_dtor = is_constructor_or_destructor(simple_name, class_context)

	return {
		name = func_name,
		simple_name = simple_name,
		return_type = return_type,
		params = params,
		qualifiers = qualifiers,
		trailing_qualifiers = trailing_qualifiers,
		class_context = class_context,
		is_constructor = is_ctor,
		is_destructor = is_dtor,
		node = fdef,
		bufnr = bufnr,
	}
end

-- Extrai o nome do parâmetro a partir do texto completo
local function extract_param_name(param_text)
	-- Remove valores padrão (tudo após '=')
	param_text = param_text:match("^(.-)%s*=") or param_text
	
	-- Casos especiais C++
	if param_text:match("%.%.%.") then
		return "args" -- variadic
	end
	
	-- Pega a última "palavra"
	local name = param_text:match("([%w_]+)%s*$")
	return name or param_text
end

--- Extrai apenas o tipo do parâmetro (sem o nome)
local function extract_param_type(param_text)
	-- Remove valores padrão
	param_text = param_text:match("^(.-)%s*=") or param_text
	
	-- Remove o nome do parâmetro (última palavra)
	local type_part = param_text:match("^(.*)%s+[%w_]+%s*$")
	return type_part or param_text
end

--- Insere um comentário em estilo Doxygen acima da função C++ atual
function M.insert_doc_for_current_function(bufnr)
	local info = get_current_function_info(bufnr)
	if not info then
		return
	end

	local fdef = info.node
	local start_row = fdef:range()
	local params = info.params or {}

	-- Monta a assinatura
	local qual_str = #info.qualifiers > 0 and (table.concat(info.qualifiers, " ") .. " ") or ""
	local trail_str = #info.trailing_qualifiers > 0 and (" " .. table.concat(info.trailing_qualifiers, " ")) or ""
	
	local signature
	if info.is_constructor then
		signature = qual_str .. info.name .. "(" .. table.concat(params, ", ") .. ")" .. trail_str
	elseif info.is_destructor then
		signature = qual_str .. info.name .. "()" .. trail_str
	else
		signature = qual_str .. info.return_type .. " " .. info.name .. "(" .. table.concat(params, ", ") .. ")" .. trail_str
	end

	local lines = {}
	table.insert(lines, "/**")
	
	if info.is_constructor then
		table.insert(lines, " * @brief Construtor da classe " .. (info.class_context or ""))
	elseif info.is_destructor then
		table.insert(lines, " * @brief Destrutor da classe " .. (info.class_context or ""))
	else
		table.insert(lines, " * @brief Descrição da função " .. info.simple_name)
	end
	
	table.insert(lines, " *")
	table.insert(lines, " * Documentação gerada automaticamente usando Tree-sitter para C++.")
	table.insert(lines, " *")
	table.insert(lines, " * Assinatura:")
	table.insert(lines, " *   " .. signature .. ";")

	if #params > 0 then
		table.insert(lines, " *")
		for _, p in ipairs(params) do
			local pname = extract_param_name(p)
			local ptype = extract_param_type(p)
			table.insert(lines, " * @param " .. pname .. " " .. ptype)
		end
	end

	if not info.is_constructor and not info.is_destructor then
		table.insert(lines, " *")
		table.insert(lines, " * @return " .. info.return_type)
	end
	
	table.insert(lines, " */")

	-- Insere o comentário acima da função
	vim.api.nvim_buf_set_lines(info.bufnr, start_row, start_row, false, lines)

	vim.notify("Comentário Doxygen inserido para " .. info.name, vim.log.levels.INFO)
end

return M
