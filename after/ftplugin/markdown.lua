vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.textwidth = 64
vim.opt_local.conceallevel = 2
vim.opt_local.expandtab = true
vim.opt_local.wrap = false
vim.opt_local.smartcase = true
vim.opt_local.infercase = true

vim.g.mkdp_auto_start = 0
vim.g.mkdp_auto_close = 1
vim.g.mkdp_refresh_slow = 0
vim.g.mkdp_command_for_global = 0
vim.g.mkdp_open_to_the_world = 0
vim.g.mkdp_open_ip = ""
-- vim.g.mkdp_browser = "google-chrome-stable"
vim.g.mkdp_browser = "/opt/google/chrome/google-chrome"
vim.g.mkdp_echo_preview_url = 0
vim.g.mkdp_browserfunc = ""
vim.g.mkdp_markdown_css = ""
vim.g.mkdp_highlight_css = ""
vim.g.mkdp_port = ""
vim.g.mkdp_theme = "dark"
vim.g.mkdp_page_title = "${name}"
vim.g.table_mode_corner = "|"
vim.g.table_mode_corner_corner = "|"

vim.cmd [[highlight! link Headline TSConstructor]]

-- vim.b["surround_" .. vim.fn.char2nr "c"] = "\\\1command\1{\r}"
-- vim.b["surround_" .. vim.fn.char2nr "q"] = "\"\r\""
-- vim.b["surround_" .. vim.fn.char2nr "1"] = "\"\r\""
-- vim.b["surround_" .. vim.fn.char2nr "q"] = "\\enquote{\r}"
-- enable cursorline (L) and cmdline help (H)
vim.g.quickmenu_options = "HL"

--  XXX: 😢     > não tenho uma opção de formatação definida ainda
vim.opt_local.formatoptions = "2jtcqln"

-- vim.opt_local.formatprg = string.format("fmt -w %s", vim.bo.textwidth)
vim.bo.equalprg = string.format("fmt -w %s", vim.bo.textwidth)

--[[
vim.g.projectionist_heuristics = {
  ['*.md'] = {
    ['*.md'] = {
      ['make'] = 'pandoc {file} --to=html5 -o %<.html -s --highlight-style tango -c css=pandoc.css',
      ['dispatch'] = 'pandoc {file} -o %<.tex',
      ['start'] = 'pandoc {file} --pdf-engine=xelatex -o %<.pdf',
      ['type'] = 'md'
    }
  }
}
--]]
vim.g.projectionist_heuristics = {
    ["*.md"] = {
        ["*.md"] = {
            ["make"] = "pandoc {file} --to=html5 -o %<.html -s --highlight-style tango -c css=pandoc.css",
            ["dispatch"] = "MarkdownPreviewStop",
            ["start"] = "MarkdownPreview",
            ["toggle"] = "MarkdownPreviewToggle",
            ["stop"] = "MarkdownPreviewStop",
            ["type"] = "markdown",
        },
    },
}

--local start_cmd = vim.fn["projectionist#query_exec"]("start")
-- echo projectionist#query('start')[0][1]
-- echo projectionist#query('stop')[0][1]
-- echo projectionist#query('toggle')[0][1]

vim.cmd [[
nmenu Markdown.Start  :exe " ".projectionist#query('start')[0][1]
nmenu Markdown.Stop   :exe " ".projectionist#query('stop')[0][1]
nmenu Markdown.Toggle :exe " ".projectionist#query('toggle')[0][1]
nmenu Markdown.toHTML :lua require'libuv.markdown'.convertFile()
" nmenu Markdown.Slide  :lua require'telegraph'.telegraph({cmd='lookatme {filepath} --live-reload --style gruvbox-dark', how='tmux'})
]]

-- vim.api.nvim_set_keymap("n", "<space>0", "<Cmd>call projectionist#activate()<CR>", {noremap = true, silent = true})
vim.api.nvim_set_keymap(
    "n",
    "<F12>",
    "<Cmd>call Menu2Quick('Markdown', 'n')<CR>",
    { noremap = true, silent = true }
)

local function get_line_range_of_visual_block()
    local first_line = vim.fn.getpos("'<")[2]
    local last_line = vim.fn.getpos("'>")[2]
    return { first_line - 1, last_line + 1 }
end

local function code_block(opts)
    local range = get_line_range_of_visual_block()
    --[[
  local mode = vim.api.nvim_get_mode().mode
  if mode == "v" or mode == "V" then
    print("Selected lines:", range[1] + 1, "to", range[2]) -- Exibe as linhas selecionadas corretamente
  end
]]
    local block_start = string.format("```{%s}", opts and opts.args or "bash")
    vim.api.nvim_buf_set_text(0, range[1], 0, range[1], 0, { block_start, "" })

    if range[2] >= vim.api.nvim_buf_line_count(0) then
        vim.api.nvim_buf_set_lines(0, range[2], range[2], true, { "" })
    end

    vim.api.nvim_buf_set_text(0, range[2], 0, range[2], 0, { "```", "" })
end

vim.api.nvim_create_user_command(
    "CodeBlock",
    code_block,
    { nargs = "?", range = true }
)

-- Ajustando a função global corretamente
_G.my_code_block = function()
    code_block()
end

vim.api.nvim_set_keymap(
    "v",
    "<leader>cb",
    "<ESC><CMD>lua my_code_block()<CR>",
    { noremap = true, silent = true }
)

-- mapeamento para o gf
-- mao precisa:
--
-- gf: abre arquivo locais no diretório corrente
-- gx: abre links em browsers
--
-- local has_obsidian, obsidian = pcall(require, "obsidian")
-- if has_obsidian then
--     vim.keymap.set("n", "gf", function()
--         if obsidian.util.cursor_on_markdown_link() then
--             return obsidian.util.gf_passthrough()
--             -- return "<cmd>ObsidianFollowLink<CR>"
--         else
--             return "gf"
--         end
--     end, { desc = "Follow Link", noremap = false, expr = true, buffer = true })
-- end
--  {
-- ...
-- follow_url_func = function(url)
--     local abs_file_url = string.match(url, "file:(.+)")
--     if abs_file_url ~= nil then
--         vim.fn.execute("edit " .. abs_file_url)
--     else
--         vim.fn.jobstart({ "xdg-open", url })
--     end
-- end,
-- ...
-- }
--

local null_ls = require("null-ls")
null_ls.setup {
    sources = {
        -- null_ls.builtins.completion.spell,
        null_ls.builtins.completion.luasnip,
    }
}

local render = require("render-markdown")
render.setup({
    completions = { lsp = { enabled = true } },
})
