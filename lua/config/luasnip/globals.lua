local M = {}

function M.setup()
  local ls = require("luasnip")
  local events = require("luasnip.util.events")

  local snippet = ls.s
  local snippet_from_nodes = ls.sn
  local t = ls.text_node
  local i = ls.insert_node
  local f = ls.function_node
  local c = ls.choice_node
  local d = ls.dynamic_node

  local toexpand_count = 0

  local same = function(index)
    return f(function(args)
      return args[1]
    end, { index })
  end

  ls.add_snippets("all", {
    snippet("simple", t("wow, you were right!")),

    snippet("toexpand", c(1, { t("hello"), t("world"), t("last") }), {
      callbacks = {
        [1] = {
          [events.enter] = function()
            toexpand_count = toexpand_count + 1
            print("Number of times entered:", toexpand_count)
          end,
        },
      },
    }),

    snippet("tico", c(1, { t("a"), t("b"), t("c") }), {
      callbacks = {
        [1] = {
          [events.enter] = function()
            vim.notify("Entrou no choice!", vim.log.levels.INFO)
          end,
        },
      },
    }),

    snippet("never_expands", t("this will never expand, condition is false"), {
      condition = function()
        return false
      end,
    }),

    snippet({ trig = "date" }, {
      f(function()
        return string.format(string.gsub(vim.bo.commentstring, "%%s", " %%s"), os.date())
      end, {}),
    }),

    snippet("for", {
      t("for "),
      i(1, "k, v"),
      t(" in "),
      i(2, "ipairs()"),
      t({ "do", "  " }),
      i(0),
      t({ "", "" }),
      t("end"),
    }),

    snippet("hdr", {
      t("===="),
      i(1, "Título"),
      t({ "", "====" }),
      i(0),
    }),
  })

  ls.add_snippets("all", {
    snippet(
      { trig = "$$ (.*)", regTrig = true },
      f(function(_, snip, command)
        if snip.captures[1] then
          command = snip.captures[1]
        end

        local file = io.popen(command, "r")
        if not file then
          return { "$ " .. (snip.captures[1] or "") }
        end

        local res = { "$ " .. snip.captures[1] }
        for line in file:lines() do
          table.insert(res, line)
        end
        file:close()
        return res
      end, {}, "ls"),
      {
        show_condition = function()
          return false
        end,
      }
    ),
  })

  local js_attr_split = function(args)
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

  -- opcional: deixar disponível globalmente se um dia quiser reutilizar
  _G.__luasnip_js_attr_split = js_attr_split
  _G.__luasnip_same = same
end

return M
