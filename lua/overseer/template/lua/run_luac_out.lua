return {
    name = "[overseer] run luac.out",

    builder = function()
        local Path = require("pathlib")
        local cwd = Path.cwd()

        local file = vim.fn.expand("%:p")
        local outfile = "luac.out"

        -- Se já existe bytecode → só executa
        if cwd:child(outfile):exists() then
            return {
                cmd = { "lua" },
                args = { outfile },
                components = {
                    { "on_output_quickfix", set_diagnostics = true },
                    "default",
                },
            }
        end

        --[[
        -- Fallback: compila e executa
        return {
            cmd = { "sh" },
            args = {
                "-c",
                string.format("luac -o %s %s && lua %s", outfile, file, outfile),
            },
            components = {
                { "on_output_quickfix", set_diagnostics = true },
                "default",
            },
        }
]]
    end,

    desc = "run lua bytecode (luac.out)",

    condition = {
        filetype = { "lua" },
    },
}
