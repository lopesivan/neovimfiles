-- lua/config/snips/init.lua
local ls = require("luasnip")

local snippet = ls.s
local f = ls.function_node
local t = ls.text_node
local i = ls.insert_node

local function shortcut(val)
    if type(val) == "string" then
        return { t({ val }), i(0) }
    end

    if type(val) == "table" then
        local out = {}
        for k, v in ipairs(val) do
            out[k] = type(v) == "string" and t({ v }) or v
        end
        return out
    end

    return val
end

local M = {}

M.same = function(index)
    return f(function(args)
        return args[1]
    end, { index })
end

M.make = function(tbl)
    local result = {}
    for k, v in pairs(tbl) do
        local desc = type(v) == "table" and v.desc or nil
        table.insert(result, snippet({ trig = k, desc = desc }, shortcut(v)))
    end
    return result
end

return M
