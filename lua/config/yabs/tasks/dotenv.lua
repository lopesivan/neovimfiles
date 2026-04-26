local util = require("config.yabs.util")
local load_from_env = util.load_commands_from_env

local file_exists = require("yabs.conditions").file_exists

return {
    ["dotenv.local"] = {
        command = function()
            load_from_env("cmd_build", "local")
        end,
        condition = file_exists(".env"),
        type = "lua",
        desc = "executa LOCAL={cmd1, cmd2,..} presente em .env",
    },

    ["dotenv.test"] = {
        command = function()
            load_from_env("cmd", "test")
        end,
        condition = file_exists(".env"),
        type = "lua",
        desc = "executa TEST={cmd1, cmd2,..} presente em .env",
    },

    ["dotenv.git"] = {
        command = function()
            load_from_env("cmd", "git")
        end,
        condition = file_exists(".env"),
        type = "lua",
        desc = "executa GIT={cmd1, cmd2,..} presente em .env",
    },
}
