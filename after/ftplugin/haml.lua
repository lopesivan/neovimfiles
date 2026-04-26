--[[
" ----------------------------------------------------------------------------
" <F5>
" set makeprg=haml\ -f\ html5\ %\ >\ %<.html
" <F9>
" let b:start = 'haml -f html5 '.expand('%').' '.expand('%:r').'.html'
" <F10>
" let b:dispatch = 'faml render '.expand('%')
" ----------------------------------------------------------------------------
let g:projectionist_heuristics = {
      \   '*.haml': {
      \     '*.haml': {
      \       'make': 'haml --double-quote-attributes -f xhtml {file} {}.xml',
      \       'dispatch': 'faml render {file} >{}.xml',
      \       'type': 'haml'
      \     }
      \   }
      \ }
--]]

-- vim.g.projectionist_heuristics = {
--     ["*.haml"] = {
--         ["*.haml"] = {
--             ["make"] = "haml --double-quote-attributes -f xhtml {file} {}.xml",
--             ["dispatch"] = "faml render {file} >{}.xml",
--             ["type"] = "haml",
--         },
--     },
-- }

vim.g.VimuxPromptString = "haml"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+HAML"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
  ["*.haml"] = {
    ["*.haml"] = {
      ["make"] = "haml {file} {}.xml",
      ["run"] = "lua require('config.neovim_dev').app('haml',{'{file}'})",
      ["async_run"] = "AsyncRun -mode=term -pos=tmux haml {file} {}.xml",
      ["quit"] = "call VimuxCloseRunner()",
      ["clean"] = "!rm {}.xml",
      ["type"] = "haml",
    },
  },
}
local nmap = require("config.dispatch").nmap
nmap({ "<leader><CR>", "run", "nvim_dev Run", "Run in Console" })
nmap({ "<leader><leader><CR>", "async_run", "Async Run", "Generate xml" })
nmap({ "<leader><leader>q", "quit", "Close window", "Close window" })
nmap({ "<c-l>", "clean", "Remove", "Remove xml" })

--
