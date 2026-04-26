-- ftdetect/expect.lua
--
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  -- group = group,
  pattern = { "*.expect" },
  callback = function()
    vim.bo.filetype = "expect"
  end,
})
