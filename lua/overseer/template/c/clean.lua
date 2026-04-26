return {
    name = "[overseer] clean",
    builder = function()
        local Path = require "pathlib"
        local cwd = Path.cwd()
        if cwd:child("Makefile"):exists() then
            return {
                cmd = { "make" },
                args = { "clean" },
            }
        end
        -- Full path to current file (see :help expand())
        local file = vim.fn.expand "%:p"
        local outfile = string.format("./%s", vim.fn.expand "%:r")
        return {
            cmd = { "rm" },
            args = { outfile },
            -- components = { { "on_output_quickfix", open = true }, "default" },
        }
    end,
    desc = "clean with rm/make clean",
    condition = {
        filetype = { "c" },
    },
}
