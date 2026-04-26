local app = require("config.neovim_dev").app
local file_exists = require("yabs.conditions").file_exists

return {
    ["mvn package -Dorg.slf4j.simpleLogger.defaultLogLevel=debug"] = {
        command = function()
            app("mvn", { "package", "-Dorg.slf4j.simpleLogger.defaultLogLevel=debug" })
        end,
        condition = file_exists("pom.xml"),
        type = "lua",
    },

    ["mvn compile"] = {
        command = function()
            app("mvn", { "compile" })
        end,
        condition = file_exists("pom.xml"),
        type = "lua",
    },

    ["mvn clean"] = {
        command = function()
            app("mvn", { "clean" })
        end,
        condition = file_exists("pom.xml"),
        type = "lua",
    },

    ["mvn exec:java"] = {
        command = function()
            app("mvn", { "exec:java" })
        end,
        condition = file_exists("pom.xml"),
        type = "lua",
    },

    ["mvn jar:jar"] = {
        command = function()
            app("mvn", { "jar:jar" })
        end,
        condition = file_exists("pom.xml"),
        type = "lua",
    },
}
