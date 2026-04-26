local M = {}

function M.setup()
  local ls = require("luasnip")
  local shared = require("config.snips")

  local t = ls.text_node
  local i = ls.insert_node
  local f = ls.function_node
  local d = ls.dynamic_node

  local make = shared.make
  local same = shared.same

  local function js_attr_split(args)
    local snippet_from_nodes = ls.sn
    local c = ls.choice_node

    local val = args[1][1]
    local split = vim.split(val, ".", { plain = true })

    local choices = {}
    local thus_far = {}

    for index = 0, #split - 1 do
      table.insert(thus_far, 1, split[#split - index])
      table.insert(choices, t({ table.concat(thus_far, ".") }))
    end

    return snippet_from_nodes("all", c(1, choices))
  end

  local function fill_line(char)
    return function()
      local row = vim.api.nvim_win_get_cursor(0)[1]
      local lines = vim.api.nvim_buf_get_lines(0, row - 2, row, false)
      return string.rep(char, #lines[1])
    end
  end

  ls.add_snippets("rst", make({
    jsa = {
      ":js:attr:`",
      d(2, js_attr_split, { 1 }),
      " <",
      i(1),
      ">",
      "`",
    },

    link = { ".. _", i(1), ":" },

    head = f(fill_line("="), {}),
    sub = f(fill_line("-"), {}),
    subsub = f(fill_line("^"), {}),

    ref = { ":ref:`", same(1), " <", i(1), ">`" },
  }))
end

return M
