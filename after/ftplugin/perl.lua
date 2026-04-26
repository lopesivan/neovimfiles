-- perl.lua
--
vim.opt_local.tabstop = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.textwidth = 78

vim.opt_local.expandtab = true
vim.opt_local.smarttab = true

vim.b["surround_" .. vim.fn.char2nr("p")] = 'print "\r";'
-- vim.b["surround_" .. vim.fn.char2nr "q"] = '"\r"'

vim.g.VimuxPromptString = "perl"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+PERL"
vim.g.VimuxCloseOnExit = 1
vim.g.projectionist_heuristics = {
  ["*.pl"] = {
    ["*.pl"] = {
      ["start"] = "reply",
      ["make"] = "perl {file}",
      ["run"] = "lua require('config.neovim_dev').app('perl',{'{file}'})",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux perl {file}",
      ["quit"] = "call VimuxCloseRunner()",
      ["type"] = "perl",
    },
  },
}

local nmap = require("config.dispatch").nmap
nmap({ "s<CR>", "start", "Ipython", "Run python interpreter" })
nmap({ "<leader><CR>", "run", "nvim_dev Run", "Run perl" })
nmap({ "<leader><leader><CR>", "async_run", "Async Run", "Run in tmux" })
nmap({ "<leader><leader>q", "quit", "Close window", "Close tmux window" })
