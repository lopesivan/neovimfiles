-- astyle.lua
--[[ -------------------------------------------------------------------------

if vim.fn.executable "astyle" == 0 then
    return
end

vim.cmd [[
  augroup Astyle
    au!
    autocmd BufWritePre *.c :lua require("config.astyle").format()
  augroup END
]]

---------------------------------------------------------------------------- ]]
