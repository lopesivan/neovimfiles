local app = require("config.neovim_dev").app
local file_exists = require("yabs.conditions").file_exists

return {
    ["./gradlew run"] = {
        command = function()
            app("./gradlew", { "run" })
        end,
        condition = file_exists("gradlew"),
        type = "lua",
    },

    ["./gradlew jar"] = {
        command = function()
            app("./gradlew", { "jar" })
        end,
        condition = file_exists("gradlew"),
        type = "lua",
    },

    ["./gradlew clean"] = {
        command = function()
            app("./gradlew", { "clean" })
        end,
        condition = file_exists("gradlew"),
        type = "lua",
    },

    ["./gradlew build"] = {
        command = function()
            app("./gradlew", { "build" })
        end,
        condition = file_exists("gradlew"),
        type = "lua",
    },

    ["./gradlew --stop"] = {
        command = function()
            app("./gradlew", { "--stop" })
        end,
        condition = file_exists("gradlew"),
        type = "lua",
    },
}
