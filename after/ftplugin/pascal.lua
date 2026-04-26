-- pascal.lua
local set = vim.opt_local
set.tabstop = 4
set.softtabstop = 4
set.shiftwidth = 4
set.textwidth = 78

set.expandtab = true
set.smarttab = true

-- fold
if true then
    set.foldcolumn = "1"
    set.foldenable = true
    set.foldmethod = "expr"
    set.foldexpr = "v:lua.vim.lsp.foldexpr()"
    set.foldtext = require("config.foldtext")
end

-- vim.b.start="ipython -i %"
vim.b["surround_" .. vim.fn.char2nr("p")] = 'writeln ("\r")'
-- vim.b["surround_" .. vim.fn.char2nr "q"] = '"\r"'

vim.g.VimuxPromptString = "pascal"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+PASCAL"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
    ["*.pas"] = {
        ["*.pas"] = {
            ["Make"] =
            "lua require('config.neovim_dev').app('fpc',{'-Fu/usr/lib/x86_64-linux-gnu/fpc/3.2.2/units/x86_64-linux/rtl','{file}'})",
            ["run"] = "lua require('config.neovim_dev').app('./{}')",
            ["async_run"] = "AsyncRun -mode=term -pos=tmux fpc {file}",
            ["quit"] = "call VimuxCloseRunner()",
            ["clean"] = "!rm {project}/{} {project}/{}.o",
            ["type"] = "pascal",
        },
    },
}
--[[
estou na dúvida como trabalho com pascal?
* primeiro identifique seu compilador:
$ W fpc
Comando:       fpc
Link:          /bin/fpc
Localização:   /usr/bin/x86_64-linux-gnu-fpc-3.2.2
Tipo:          Link simbólico
  Nível 1:    /bin/fpc -> /etc/alternatives/fpc
  Nível 2:    /etc/alternatives/fpc -> /usr/bin/x86_64-linux-gnu-fpc-3.2.2
Permissões:    -rwxr-xr-x 507K

como é o 3.2.2 eu vou no diretório `/home/ivan/.config/freepascal`
e seleciono o branch ** lazarus-3.0 **
$ git ls
* lazarus-3.0
  lazarus-4.0

feito isso vou no código, edito, salvo e faco make e depois run
Make - m<CR>                 compile
Run  - <space><CR>           roda o executável

--]]

local nmap = require("config.dispatch").nmap
nmap({ "<leader><CR>", "run", "nvim_dev Run", "Run python" })
nmap({ "m<CR>", "Make", "nvim_dev Run", "Compile" })

nmap({ "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" })
nmap({ "<leader><leader>q", "quit", "Close window", "Close tmux window" })
nmap { "<c-l>", "clean", "Remove" }

-- nmap { "r<CR>", "yabs_run", "Run" }
-- nmap { "d<CR>", "yabs_debug", "Debug" }
-- nmap { "d<CR>", "yabs_monitor", "Monitor" }
