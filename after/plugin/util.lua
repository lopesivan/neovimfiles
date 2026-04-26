-- util.lua

-- require("utils.search_flash").setup({
-- 	blinktime = 0.08, -- ajuste se quiser
-- })

-- Better block-wise operations on selected area
local blockwise_force = function(key)
  local c_v = vim.api.nvim_replace_termcodes("<C-v>", true, false, true)
  local keyseq = {
    I = { v = "<C-v>I", V = "<C-v>^o^I", [c_v] = "I" },
    A = { v = "<C-v>A", V = "<C-v>0o$A", [c_v] = "A" },
    -- gI = { v = "<C-v>0I", V = "<C-v>0o$I", [c_v] = "0I" },
  }
  return function()
    return keyseq[key][vim.fn.mode()]
  end
end

vim.keymap.set("x", "I", blockwise_force("I"), { expr = true, noremap = true, desc = "Blockwise Insert" })
vim.keymap.set("x", "A", blockwise_force("A"), { expr = true, noremap = true, desc = "Blockwise Append" })
-- vim.keymap.set("x", "gI", blockwise_force("gI"), { expr = true, noremap = true, desc = "Blockwise Insert" })
