vim.g.VimuxPromptString = "Vala"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+Octave"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
    ["*.vala"] = {
        ["*.vala"] = {
            -- ["start"] = "vala {file}",
            ["make"] = "valac {file}",
            ["dispatch"] = "valac --ccode {file}",
            ["run_bin"] = "lua require('config.neovim_dev').app('./{}')",
            ["run"] = "lua require('config.neovim_dev').app('vala',{'{}.vala'})",
            ["yabs_build"] = "build",
            ["yabs_compile_source"] = "compile_source",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux vala {file}",
            ["clean"] = "!rm {project}/{}",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "vala",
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

--      ./main             r<CR>             run_bin
--      vala               <space><CR>       run
--      valac              m<CR>             compile
--      valac --ccode      m<CR>             gen code .C/.H
--      valac --ccode      <space><space>g   gen code .C/.H
--
local nmap = require("config.dispatch").nmap
nmap { "r<CR>", "run_bin", "nvim_dev Run" }
nmap { "<leader><CR>", "run", "nvim_dev Run" }

nmap { "<space><space>b", "yabs_build", "build", "valac/run" }
nmap { "<space><space>c", "yabs_compile_source", "compile_source", "valac/run" }

-- m<CR>
nmap { "d<CR>", "dispatch", "Dispatch", "Gera código .C/.H" }
nmap { "<c-l>", "clean", "Remove" }
nmap { "<leader><leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }
-- eof
