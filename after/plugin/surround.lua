vim.keymap.set("n", "<leader><leader>sw", function()
  local char = vim.fn.input "entre com o char: "
  if char and #char > 0 then
    vim.cmd("normal ysiw" .. char)
  end
end, { desc = "surround word", silent = true })
