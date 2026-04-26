local util = require("config.yabs.util")
local capture = util.capture_command_output

local app = require("config.neovim_dev").app
local file_exists = require("yabs.conditions").file_exists

local has_ant_android_files = file_exists("build.xml") and file_exists("AndroidManifest.xml")

return {
    ["ant debug"] = {
        command = function()
            app("ant", { "debug" })
        end,
        condition = file_exists("build.xml"),
        type = "lua",
    },

    ["ant release"] = {
        command = function()
            app("ant", { "release" })
        end,
        condition = file_exists("build.xml"),
        type = "lua",
    },

    ["adb run"] = {
        command = function()
            local pkg = capture("xmlstarlet select -T -t -v '//manifest/@package' -n AndroidManifest.xml")
            local act = capture(
                'xmlstarlet select -T -t -v "//manifest/application/activity/@android:name" -n AndroidManifest.xml'
            )
            app("adb", { "shell", "am", "start", "-n", ("%s/%s"):format(pkg, act) })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },

    ["adb uninstall"] = {
        command = function()
            local pkg = capture("xmlstarlet select -T -t -v '//manifest/@package' -n AndroidManifest.xml")
            app("adb", { "uninstall", ("%s"):format(pkg) })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },

    ["ant installd"] = {
        command = function()
            app("ant", { "installd" })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },

    ["ant installr"] = {
        command = function()
            app("ant", { "installr" })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },

    ["adb shell input keyevent KEYCODE_BACK"] = {
        command = function()
            app("adb", { "shell", "input", "keyevent", "KEYCODE_BACK" })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },

    ["adb shell input keyevent KEYCODE_HOME"] = {
        command = function()
            app("adb", { "shell", "input", "keyevent", "KEYCODE_HOME" })
        end,
        condition = has_ant_android_files,
        type = "lua",
    },
}
