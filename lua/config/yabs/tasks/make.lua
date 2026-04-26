local make = require("config.neovim_dev").make
local file_exists = require("yabs.conditions").file_exists

return {
    make = {
        command = function()
            make({})
        end,
        opts = { open_on_run = "always" },
        type = "lua",
        condition = file_exists("Makefile"),
    },

    ["make run"] = {
        command = function()
            make({ "run" })
        end,
        opts = { open_on_run = "always" },
        condition = file_exists("Makefile"),
        type = "lua",
    },

    ["make test"] = {
        command = function()
            make({ "test" })
        end,
        opts = { open_on_run = "always" },
        condition = file_exists("Makefile"),
        type = "lua",
    },

    ["make clean"] = {
        command = function()
            make({ "clean" })
        end,
        opts = { open_on_run = "always" },
        condition = file_exists("Makefile"),
        type = "lua",
    },

    ["make install"] = {
        command = function()
            make({ "install" })
        end,
        opts = { open_on_run = "always" },
        condition = file_exists("Makefile"),
        type = "lua",
    },

    ["make uninstall"] = {
        command = function()
            make({ "uninstall" })
        end,
        opts = { open_on_run = "always" },
        condition = file_exists("Makefile"),
        type = "lua",
    },
}
