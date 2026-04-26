vim.opt_local.commentstring = "% %s"

vim.g.easy_align_delimiters = {
  -- aperto =
  ["="] = {
    ["pattern"] = "=",
    ["ignore_groups"] = { "String" },
    ["ignore_unmatched"] = 0,
  },
  -- aperto %
  ["%"] = {
    ["pattern"] = "%",
    ["ignore_groups"] = {},
    ["ignore_unmatched"] = 0,
  },
}

vim.b["surround_" .. vim.fn.char2nr("p")] = 'disp("\r")'

vim.g.VimuxPromptString = "octave"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+Octave"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
  ["*.oc"] = {
    ["*.oc"] = {
      ["start"] = "octave --persist {file}",
      ["make"] = "octave {file}",
      ["run"] = "lua require('config.neovim_dev').app('octave',{'-q','{file}'})",
      ["applog"] = "lua require('config.neovim_dev').applog('octave', {'{file}'}, '{file}.log')",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux octave --persist {file}",
      -- ["run"] = 'lua require("config.neovim_dev").app("octave",{file})',
      ["some_variable"] = "foo",
      ["quit"] = "call VimuxCloseRunner()",
      ["type"] = "octave",
    },
  },
}
-- projectionist#query_scalar('some_variable')
-- nmenu Quarto.QuartoPreview  :exe " ".projectionist#query('QuartoPreview')[0][1]
-- echo projectionist#query_scalar('quit')[0]
-- function! projectionist#query_raw(key, ...) abort
-- function! projectionist#query_file(key, ...) abort
-- function! projectionist#query_exec(key, ...) abort
-- function! projectionist#query_scalar(key) abort
--
--
local nmap = require("config.dispatch").nmap
nmap({ "s<CR>", "start", "Octave Interativo", "Octave Interativo" })
nmap({ "<leader><CR>", "run", "nvim_dev Run", "nvim_dev Run" })
nmap({ "<space><space>l", "applog", "applog", "make and save log" })
nmap({ "<leader><leader><CR>", "async_run", "Async Run" })
nmap({ "<leader><leader>q", "quit", "Close window" })

-- lsp para octave
--[[

local lsp_server = "/home/ivan/.config/nvim-pde-local/mlang/out/server.js"

-- Define o root_dir como função mesmo
local root_dir = function()
    return vim.fn.getcwd()
end

-- Verifica se o servidor realmente existe no disco
if vim.fn.filereadable(lsp_server) == 1 then
    vim.lsp.start {
        name = "mplang_ls", -- um nome único
        cmd = { lsp_server },
        cmd = { "node", lsp_server, "--stdio" },
        root_dir = root_dir(),
    }
else
    vim.notify("mplang-server não encontrado em: " .. lsp_server, vim.log.levels.ERROR)
end
]]

-- eof
