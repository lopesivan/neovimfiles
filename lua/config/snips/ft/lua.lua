-- ~/.config/nvim-ide/neovim-pde/lua/config/snips/ft/lua.lua
local ls = require("luasnip")

-- sub-snippet p/ dynamic_node
local snippet_from_nodes = ls.sn

-- nodes
local i = ls.insert_node
local t = ls.text_node
local d = ls.dynamic_node
local c = ls.choice_node
local f = ls.function_node

-- extras
local fmt = require("luasnip.extras.fmt").fmt

-- helpers compartilhados (fallback se R não existir)
local shared = (rawget(_G, "R") and R("config.snips")) or require("config.snips")
local same = shared.same
local make = shared.make

-- util
local newline = function(text)
	return t({ "", text })
end

-- Gera nome p/ require("a.b-c") ou "autor/modulo"
local require_var = function(args, _)
	local text = (args[1] and args[1][1]) or ""
	if text == "" then
		return snippet_from_nodes(nil, { c(1, { t("mod") }) })
	end

	local slash_split = vim.split(text, "/", { plain = true })
	local right = slash_split[#slash_split] or text

	local dot_parts = vim.split(right, ".", { plain = true })
	if #dot_parts == 0 then
		dot_parts = { right }
	end
	for k, v in ipairs(dot_parts) do
		dot_parts[k] = (v:gsub("%-", "_"))
	end

	local options = {}
	table.insert(options, t(dot_parts[#dot_parts]))
	for len = #dot_parts - 1, 1, -1 do
		local chunk = table.concat(vim.list_slice(dot_parts, len, #dot_parts), "_")
		if chunk ~= dot_parts[#dot_parts] then
			table.insert(options, t(chunk))
		end
	end

	return snippet_from_nodes(nil, { c(1, options) })
end

-- timestamp
local now_ts = function()
	return os.date("%Y-%m-%d %H:%M")
end

-- 📌 REGISTRA os snippets deste FT:
ls.add_snippets(
	"lua",
	make({
		-- Apenas referência para seu formatter
		["ignore"] = { desc = "stilua ignore", "--stylua: ignore" },

		-- (bonus rápido) TODO com timestamp
		["todo"] = {
			desc = "TODO com timestamp",
			"-- TODO(",
			i(1, "ivan"),
			" @ ",
			f(function()
				return now_ts()
			end),
			"): ",
			i(0, "descrição"),
		},
		["xprint"] = {
			desc = 'xprint "{var} = {var}"',
			'xprint("{',
			i(1, "var"),
			' } = {}",{',
			same(1),
			"})",
		},
		["yprint"] = {
			desc = 'yprint "{v1} == {v2} bb {v1} kk {v2}"',
			'yprint("{',
			i(1, "v1"),
			"} == {",
			i(2, "v2"),
			"} bb {",
			same(1),
			"} kk {",
			same(2),
			'}",{',
			same(1),
			", ",
			same(2),
			"})",
		},
	})
)
