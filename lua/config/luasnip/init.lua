local M = {}

function M.setup()
  local ok, ls = pcall(require, "luasnip")
  if not ok then
    return
  end

  local types = require("luasnip.util.types")

  ls.config.set_config({
    history = false,
    updateevents = "TextChanged,TextChangedI",
    region_check_events = "CursorMoved,CursorHold,InsertEnter",
    delete_check_events = "TextChanged,TextChangedI",
    enable_autosnippets = true,
    ext_opts = {
      [types.choiceNode] = {
        active = {
          virt_text = { { " « ", "NonTest" } },
        },
      },
    },
  })

  require("config.luasnip.globals").setup()
  require("config.luasnip.rst").setup()
  require("config.luasnip.loader").load_ft_snippets()
  require("config.luasnip.keymaps").setup()
end

return M
