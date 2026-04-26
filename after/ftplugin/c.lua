--# configure vim.opt_local
local set = vim.opt_local
-- Define a largura do shift (usada para indentação e desindentação)
-- para 4 espaços.
set.shiftwidth = 4

-- Configuração de foldtext para usar apenas texto virtual
-- set.foldtext = "return require('ufo').getFoldedLines()"

-- Define o número de espaços que um caractere de tabulação
-- representa. Neste caso, um tab será igual a 4 espaços.
set.tabstop = 4

-- Define o número de espaços usados para cada tabulação "suave"
-- (soft tab). Isso afeta a operação de backspace, fazendo com que ela
-- remova até 4 espaços como se fossem um único tab.
set.softtabstop = 4

-- Define a largura máxima do texto para 78 caracteres. Isso é útil
-- para garantir que linhas de código ou texto não ultrapassem um certo
-- comprimento, facilitando a leitura.
set.textwidth = 78

-- Configura o Neovim para inserir espaços em vez de caracteres de
-- tabulação reais quando a tecla Tab é pressionada. Isso ajuda a manter
-- a consistência da indentação em ambientes diferentes.
set.expandtab = true

-- Habilita o autoindent, fazendo com que as novas linhas iniciem com o
-- mesmo nível de indentação das linhas anteriores. Isso é útil para
-- manter a estrutura hierárquica do código ao editar.
set.autoindent = true

-- Habilita a inferência de maiúsculas e minúsculas durante a edição
-- de texto. Isso permite que o editor ajuste automaticamente a caixa
-- (maiúscula/minúscula) das palavras baseando-se nas palavras anteriores.
set.infercase = true
-- Configura o programa externo usado pelo Neovim para formatar buffers
-- quando o comando `=` é utilizado em um visual mode range.
-- O comando abaixo configura `astyle` (Artistic Style), um formatador
-- de código para C, C++, C# e Java, com várias opções:
--
-- --pad-first-paren-out: Insere espaço entre a palavra-chave 'if', 'for',
--                        'while', e a seguinte abertura de parêntese '('.
--
-- --style=linux -A1:     Usa o estilo Linux Kernel, mas com chaves de
--                        abertura na linha seguinte.
--
-- --indent=spaces=4:     Usa espaços para indentação com uma largura
--                        de 4 espaços.
--
-- --convert-tabs:        Converte tabs em espaços para manter a
--                        consistência da indentação.
set.equalprg = "astyle --pad-first-paren-out --style=linux -A1 --indent=spaces=4 --convert-tabs"

set.path = { ".", "/usr/include/", "/usr/local/bin/" }
set.wrap = false
set.smartcase = true

--# fold
if true then
    set.foldcolumn = "1"
    set.foldenable = true
    set.foldmethod = "expr"
    set.foldexpr = "v:lua.vim.lsp.foldexpr()"
    -- set.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    set.foldtext = require("config.fold.c.foldtext")
end

--# Surround
-- uso: S key
--
-- vim.b['surround_'..vim.fn.char2nr('1')]='<CMD>\r<CR>'
-- vim.b['surround_'..vim.fn.char2nr('2')]='<CMD>lua \r<CR>'
-- vim.b['surround_'..vim.fn.char2nr('3')]='print(vim.inspect(\r))'
-- vim.b['surround_'..vim.fn.char2nr('q')]='"\r"'
-- vim.b['surround_'..vim.fn.char2nr('d')]='printf("DEBUG: %s = %\1formatação:\1","\r",kkk);'
-- vim.b["surround_" .. vim.fn.char2nr("c")] = "\\\1command: \1{\r}"
-- vim.b["surround_" .. vim.fn.char2nr("e")] =
--   "\\begin{\1environment: \1}\n\t\r\n\\end{\1\1}"

vim.b["surround_" .. vim.fn.char2nr("p")] = 'printf("\r\\n");'
-- vim.b["surround_" .. vim.fn.char2nr "q"] = '"\r"'

--# AsyncRun
vim.g.VimuxPromptString = "cansi"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+GDB"
vim.g.VimuxCloseOnExit = 1

--# Setup projectionist
vim.g.projectionist_heuristics = {
    ["*.c"] = {
        ["*.c"] = {

            -- task: start/make/run/clean    local ...
            ["start"] = "cling",
            ["make"] = "make {}",
            ["makelog"] = "lua require('config.neovim_dev').applog('make', {'{}'}, '{file}.log')",
            ["run"] = "lua require('config.neovim_dev').app('./{}')",
            ["dispatch"] = "rm {}",

            ["yabs_run"] = "run",

            -- task: make                    exite Makefile
            ["yabs_make"] = "make",
            ["yabs_make_run"] = "make run",
            ["yabs_clean"] = "make clean",
            ["yabs_autogen"] = "bash ./autogen.sh",
            ["yabs_install"] = "make install",
            ["yabs_uninstall"] = "make uninstall",

            ["yabs_build"] = "build",
            -- echo projectionist#query('CC')[0][1]
            ["CC"] = "cc -g -std=gnu99 -Wall -Wno-parentheses -c -o {}.o {file}",
            -- echo projectionist#query('LD')[0][1]
            ["LD"] = "cc -lm {}.o -o {}",
            --NOTE:: Caso eu crie o arquivo .env no diretório corrente posso
            --sobrescrever CC e LD
            -- $ cat .env
            -- CC=cc -g -c -o {}.o {file}
            --
            ["BIN"] = "./{}",
            ["clean"] = "!rm {project}/{} {project}/{}.o",
            ["type"] = "c",
        },
    },
}

--
local nmap = require("config.dispatch").nmap
-- make ->   make      SPACE SPACE m
--           clean     SPACE SPACE c
--           autogen   SPACE SPACE a
--           install   SPACE SPACE i
--           uninstall SPACE SPACE u
--
nmap({ "<space><space>a", "yabs_autogen", "autogen", "autogen" })
nmap({ "<space><space>m", "yabs_make", "make", "make" })
nmap({ "<space><space>c", "yabs_clean", "clean", "clean" })
nmap({ "<space><space>i", "yabs_install", "install", "install" })
nmap({ "<space><space>u", "yabs_uninstall", "uninstall", "uninstall" })

-- cling          s ENTER
-- execute        r ENTER
-- make           m ENTER  *****
-- build          SPACE SPACE  b
-- clean          CTRL l
--
nmap({ "s<CR>", "start", "cling" })
-- nmap { "r<CR>", "run", "Run" }
nmap({ "<space><CR>", "run", "run", "run" })
-- nmap { "<space><CR>", "make", "make", "make" }
nmap({ "<space><space>r", "yabs_make_run", "make run", "make run" })
nmap({ "<space><space>l", "makelog", "makelog", "make and save log" })
nmap({ "<space><space>b", "yabs_build", "build", "g++ build" })
-- nmap { "<c-l>", "clean", "Remove" }
nmap { "<c-l>", "clean", "Remove" }

--# Easy Align Delimiters                      f, ], ), (, w, "," VIRGULA, ";"

vim.g.easy_align_delimiters = {
    -- aperto f
    ["f"] = {
        ["pattern"] = " \\ze\\S\\+\\s*[;=]",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
    },

    -- aperto ]
    ["]"] = {
        ["pattern"] = "]",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto )
    [")"] = {
        ["pattern"] = ")",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto (
    ["("] = {
        ["pattern"] = "(",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto w
    ["w"] = {
        ["pattern"] = "\\w",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto ,
    [","] = {
        ["pattern"] = "\\w\\+,",
        ["delimiter_align"] = "l",
        ["left_margin"] = 0,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },

    -- aperto ;
    [";"] = {
        ["pattern"] = "\\w\\+;",
        ["delimiter_align"] = "l",
        ["left_margin"] = 1,
        ["right_margin"] = 0,
        ["stick_to_left"] = 0,
    },
}

--# Treesitter Query
vim.treesitter.query.set(
    "c",
    "folds",
    [[
          [
           (switch_statement)
           (case_statement)
           (comment)
          ] @fold
          (function_definition
            type: (type_identifier)  @fold
          )
          (function_definition
            body: (compound_statement)  @fold
          )
          ]]
)

--# DEPRECATED                                          function CppFoldText()
-- local function CppFoldText()
--   -- Obter o conteúdo da linha de início e fim da dobra, removendo espaços à esquerda
--   local start_fold_line = vim.fn.getline(vim.v.foldstart):gsub("^%s*", "")
--   local end_fold_line = vim.fn.getline(vim.v.foldend):gsub("^%s*", "")

--   -- Obter a identação da linha anterior à linha de início da dobra
--   local ind = vim.fn.indent(vim.fn.prevnonblank(vim.v.foldstart))

--   -- Calcular o número de linhas na dobra
--   local n_lines = vim.v.foldend - vim.v.foldstart + 1

--   -- Formatar o texto da dobra
--   local fmt_fold = start_fold_line .. ".." .. end_fold_line

--   -- Verificar se a dobra é um comentário de bloco
--   if start_fold_line:sub(1, 2) == "/*" and end_fold_line:sub(-2) == "*/" then
--     return string.rep(" ", ind)
--       .. start_fold_line:sub(1, 2)
--       .. ".."
--       .. end_fold_line:sub(-2)
--   else
--     return string.rep(" ", ind) .. fmt_fold
--   end
-- end
-- vim.opt_local.foldtext = CppFoldText()

--# Menu2Quick ........................................................ <F12>

-- vim.cmd [[
-- nmenu Copilot.LoadCopilotChat  :Lazy load CopilotChat.nvim
-- nmenu Copilot.Loadcopilot      :Lazy load copilot.vim
-- nmenu Copilot.panel            :Copilot panel
-- nmenu Copilot.panel            :Copilot log
-- ]]

-- vim.api.nvim_set_keymap(
--     "n",
--     "<F12>",
--     "<Cmd>call Menu2Quick('Copilot', 'n')<CR>",
--     { noremap = true, silent = true }
-- )

--# NULL_LS
local null_ls = require("null-ls")

null_ls.setup({
    sources = {
        null_ls.builtins.formatting.astyle,
    },
})

--# FORMAT
vim.keymap.set("n", "<leader>fc1", function()
    require("config.clang_format_selector").select_template()
end, { desc = "Selecionar .clang-format" })
vim.keymap.set("n", "<leader>fc2", function()
    require("config.astylerc_format_selector").select_template()
end, { desc = "Selecionar .astylerc" })

--#  doument function
-- vim.keymap.set("n", "<F2>", function()
-- require("config.ts_c").get_current_function_signature()
-- require("config.ts_c_name").get_function_name()
-- require("config.ts_c_args").get_function_args()
-- end, { desc = "teste" })

vim.keymap.set("n", "<leader>r0", function()
    require("config.ts.c.c").insert_doc_for_current_function()
end, { desc = "Inserir Javadoc na função C atual" })

vim.keymap.set("n", "<leader>r1", function()
    require("config.ts.c.debug_printf").insert_debug_printf_for_assignment()
end, { desc = "Inserir printf de debug para assignment" })

-- vim.keymap.set("n", "<leader>xd", function()
-- 	require("config.insert_comment_fun").debug_cpp_type()
-- 	-- require("config.insert_comment_fun").debug()
-- end, { desc = "Inserir comentário com nome/parametros" })

--# :'<,'>UformatBlock
-- Comando para desabilitar formatação automática em um bloco visual
local function get_visual_selection_range()
    local start_pos = vim.fn.getpos("'<")
    local end_pos = vim.fn.getpos("'>")
    return {
        start_line = start_pos[2],
        end_line = end_pos[2],
    }
end

local function wrap_with_format_comments(opts)
    opts = opts or {}
    local range = get_visual_selection_range()
    local buf = vim.api.nvim_get_current_buf()
    local total_lines = vim.api.nvim_buf_line_count(buf)

    -- Calcula as posições onde inserir os comentários
    local before_line = range.start_line - 1
    local after_line = range.end_line

    -- Adiciona comentários antes do bloco
    local header_comments = {
        "// Don't touch this!" .. (opts.args or ""),
        "// clang-format off" .. (opts.args or ""),
    }
    vim.api.nvim_buf_set_lines(buf, before_line, before_line, false, header_comments)

    -- Ajusta a linha final após inserção do cabeçalho
    after_line = after_line + #header_comments

    -- Garante que há linhas suficientes no buffer
    if after_line >= total_lines then
        vim.api.nvim_buf_set_lines(buf, after_line, after_line, false, { "" })
    end

    -- Adiciona comentários depois do bloco
    local footer_comments = {
        "// clang-format on",
        "// Carry on formatting",
    }
    vim.api.nvim_buf_set_lines(buf, after_line, after_line, false, footer_comments)

    -- Move o cursor para depois do bloco formatado
    vim.api.nvim_win_set_cursor(0, { after_line + #footer_comments, 0 })
end

-- Cria o comando de usuário
vim.api.nvim_create_user_command("UformatBlock", wrap_with_format_comments, {
    nargs = "?",
    range = true,
    desc = "Envolve bloco visual com comentários clang-format off/on",
})

-- Mapeia para modo visual ao invés de normal
vim.keymap.set("v", "<leader>cb", ":UformatBlock<CR>", {
    noremap = true,
    silent = true,
    desc = "Desabilitar formatação no bloco",
})

vim.keymap.set("n", "<leader>mw", function()
    vim.cmd("split | terminal ./automake.sh")
end, { desc = "Iniciar auto-make watch" })

--# modeline
-- vim:set ft=lua nowrap foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
