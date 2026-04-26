--# configure vim.opt_local
local set = vim.opt_local
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.wrap = false
set.smartcase = true
set.infercase = true

set.commentstring = "# %s"
set.foldtext = "getline(v:foldstart)"

--# Surround

-- word
-- ^^^^
-- v select + S + p
vim.b["surround_" .. vim.fn.char2nr("p")] = "{\r}"

--# VimuxRunner
vim.g.VimuxPromptString = "bash"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+Bash"
vim.g.VimuxCloseOnExit = 1

--# Map
vim.keymap.set("n", "<leader>xe", function()
  local file = vim.fn.expand("%:p") -- Caminho completo do arquivo atual
  if vim.fn.filereadable(file) == 1 then
    vim.fn.system({ "chmod", "+x", file })
    print("Arquivo tornou-se executável: " .. file)
  else
    print("Arquivo não encontrado ou não legível.")
  end
end, { desc = "Tornar arquivo executável com chmod +x" })

--# Setup projectionist
vim.g.projectionist_heuristics = {
  ["*.sh"] = {
    ["*.sh"] = {
      ["dispatch"] = "bash {file}",
      ["make"] = "bash {file}",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux bash %",
      ["quit"] = "call VimuxCloseRunner()",
      -- roda o arquivo salvo
      ["run"] = "lua require('config.neovim_dev').sh({'{file}'})",
      -- roda o que estiver definido em yabs.lua "sh"
      -- roda o buffer
      ["yabs"] = "run",
      ["type"] = "sh",
    },
  },
}

local nmap = require("config.dispatch").nmap
nmap({ "<leader><CR>", "run", "nvim_dev Run" })
nmap({ "<leader><leader><CR>", "async_run", "Async Run" })
nmap({ "<leader><leader>q", "quit", "Close window" })
nmap({ "r<CR>", "yabs", "Run" })
-- nmap { "m<CR>", "make", "Make" }
nmap({ "d<CR>", "dispatch", "Dispatch" })

--# NULL_LS

-- Lê o valor numérico do option 'tabstop'
local ts_num = vim.api.nvim_get_option_value("tabstop", {}) -- retorna, por exemplo, 4

-- Converte para string
local ts_str = tostring(ts_num)

local null_ls = require("null-ls")

null_ls.setup({
  sources = {
    -- mostra o valor da variável de ambiente, exemplo: PWD -  cursor
    -- sobre $PWD e pressiono `K'
    null_ls.builtins.hover.printenv,
    null_ls.builtins.formatting.shfmt.with({
      extra_args = { "-i", ts_str, "-ci" },
    }),
  },
})

--## require("config.shell_echo_generator").generate_shell_echoes()

-- vim.keymap.set("v", "<F2>", function()
--   require("config.shell_echo_generator").generate_shell_echoes()
-- end, { desc = "Gerar echos de variáveis shell" })

local function extract_variables(lines)
  local vars = {}
  for _, line in ipairs(lines) do
    local var = line:match("^%s*([%u_%d]+)%s*=")
    if var then
      table.insert(vars, var)
    end
  end
  return vars
end

local function generate_shell_echoes_range(line1, line2)
  -- line1, line2 são 1-based e vêm do próprio Vim (não de '<,'>)
  local start_idx = line1 - 1
  local end_idx = line2 -- exclusivo

  local lines = vim.api.nvim_buf_get_lines(0, start_idx, end_idx, false)
  if not lines or #lines == 0 then
    print("Nenhuma linha no range.")
    return
  end

  local vars = extract_variables(lines)
  if #vars == 0 then
    print("Nenhuma variável encontrada.")
    return
  end

  local echo_lines = {
    "###############################################",
    "# DEBUG                                       #",
    "###############################################",
  }

  for _, v in ipairs(vars) do
    table.insert(echo_lines, string.format("echo %s = ${%s}", v, v))
  end

  -- Inserir depois da última linha do range
  local insert_pos = line2 -- 1-based -> posição de inserção 0-based
  vim.api.nvim_buf_set_lines(0, insert_pos, insert_pos, false, echo_lines)
end

-- Comando com range
vim.api.nvim_create_user_command("ShellEcho", function(opts)
  generate_shell_echoes_range(opts.line1, opts.line2)
end, { range = true })

vim.keymap.set(
  "v",
  "<F2>",
  [[:'<,'>ShellEcho<CR>]],
  { noremap = true, silent = true, desc = "Gerar echos de variáveis shell" }
)

-- vim:set foldtext=getline(v\:foldstart) foldmethod=expr foldexpr=getline(v\:lnum)=~'^--#'?'>1'\:'=':
