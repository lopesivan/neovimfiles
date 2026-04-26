local util = require("config.yabs.util")
local console = util.console
local process_env = util.process_environment_commands

return {
    tasks = {
        run = {
            command = function()
                local name = vim.fn.expand("%<")
                console.exec(("./%s"):format(name))
            end,
            desc = "./" .. vim.fn.expand("%<"),
            type = "lua",
        },

        build = {
            command = function()
                process_env({ "CC" })
            end,
            desc = ("gcc -c -o %s %s"):format(vim.fn.expand("%<"), vim.fn.expand("%")),
            type = "lua",
        },

        deploy = {
            command = function()
                process_env({ "CC", "LD", "BIN" })
            end,
            desc = ("gcc -c %s && ./%s"):format(vim.fn.expand("%"), vim.fn.expand("%<")),
            type = "lua",
        },
    },
}
