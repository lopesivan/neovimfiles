local dap = require "dap"
vim.keymap.set("n", "c", dap.continue, { desc = "Debug: Start/Continue" })
vim.keymap.set("n", "i", dap.step_into, { desc = "Debug: Step Into" })
vim.keymap.set("n", "n", dap.step_over, { desc = "Debug: Step Over" })
vim.keymap.set("n", "o", dap.step_out, { desc = "Debug: Step Out" })
vim.keymap.set(
  "n",
  "b",
  dap.toggle_breakpoint,
  { desc = "Debug: Toggle Breakpoint" }
)
vim.keymap.set("n", "B", function()
  dap.set_breakpoint(vim.fn.input "Breakpoint condition: ")
end, { desc = "Debug: Set Breakpoint" })
