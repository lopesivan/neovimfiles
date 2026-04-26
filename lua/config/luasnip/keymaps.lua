local M = {}

function M.setup()
  local ok, ls = pcall(require, "luasnip")
  if not ok then
    return
  end

  vim.keymap.set({ "i", "s" }, "<c-k>", function()
    if ls.expand_or_jumpable() then
      ls.expand_or_jump()
    end
  end, { silent = true, desc = "LuaSnip expand/jump" })

  vim.keymap.set({ "i", "s" }, "<c-j>", function()
    if ls.jumpable(-1) then
      ls.jump(-1)
    end
  end, { silent = true, desc = "LuaSnip jump backward" })

  vim.keymap.set("i", "<c-l>", function()
    if ls.choice_active() then
      ls.change_choice(1)
    end
  end, { desc = "LuaSnip next choice" })

  vim.keymap.set("i", "<C-h>", function()
    if ls.choice_active() then
      ls.change_choice(-1)
    end
  end, { desc = "LuaSnip previous choice" })

  vim.keymap.set("i", "<c-u>", require("luasnip.extras.select_choice"), {
    desc = "LuaSnip select choice",
  })

  vim.keymap.set("n", "<leader><leader>L", function()
    for name, _ in pairs(package.loaded) do
      if name:match("^config%.luasnip") or name:match("^config%.snips") then
        package.loaded[name] = nil
      end
    end

    require("config.luasnip").setup()
    vim.notify("LuaSnip recarregado", vim.log.levels.INFO)
  end, { desc = "reload luasnip" })
end

return M
