local util = require("config.yabs.util")
local from_proj = util.execute_commands_from_projectionist

return {
    tasks = {
        build = {
            command = function()
                from_proj({ "javac", "java" })
            end,
            type = "lua",
        },
    },
}
