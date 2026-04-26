local M = {}

local f = string.format
local config_path = vim.fn.stdpath("config")

local choice_tbl = {
    ["bootstrap"] = f("%s/templates/autotools/bootstrap", config_path),
    ["autogen.sh"] = f("%s/templates/autotools/autogen.sh", config_path),
    [".solution.toml"] = f("%s/templates/config/solution.toml", config_path),
    [".clangd"] = f("%s/templates/cpp/clangd", config_path),
    [".clang-format"] = f("%s/templates/cpp/clang-format", config_path),
    [".csharpierrc.json"] = f("%s/templates/cs/csharpierrc.json", config_path),
    [".cmake-format.yaml"] = f("%s/templates/yaml/cmake-format.yaml", config_path),

    ["monitor_tex.sh"] = f("%s/templates/sh/monitor_tex.sh", config_path),
    ["monitor_files.sh"] = f("%s/templates/sh/monitor_files.sh", config_path),

    ["Makefile.gnu99"] = f("%s/templates/make/Makefile.gnu99", config_path),
    ["Makefile.latex"] = f("%s/templates/make/Makefile.latex", config_path),
    ["Makefile.cansi"] = f("%s/templates/make/Makefile.cansi", config_path),
    ["Makefile.cpp"] = f("%s/templates/make/Makefile.cpp", config_path),
    ["Makefile.java"] = f("%s/templates/make/Makefile.java", config_path),

    ["eu.uerj"] = f("%s/templates/eu/eu.uerj", config_path),

    ["astyle.cfg"] = f("%s/templates/c/astyle.cfg", config_path),

    ["local.properties"] = f("%s/templates/android/local.properties", config_path),
    ["custom_rules.xml"] = f("%s/templates/android/custom_rules.xml", config_path),
    ["build.xml"] = f("%s/templates/android/build.xml", config_path),
    ["build.sh"] = f("%s/templates/android/build.sh", config_path),
    ["automake.sh"] = f("%s/templates/automake.sh", config_path),

    [".projections.json"] = f("%s/templates/json/.projections.json", config_path),
    ["gradle.projections.json"] = f("%s/templates/json/gradle.projections.json", config_path),
    ["cansi.projections.json"] = f("%s/templates/json/cansi.projections.json", config_path),
    ["cpp.projections.json"] = f("%s/templates/json/cpp.projections.json", config_path),

    ["yabs.android"] = f("%s/templates/yabs/android.yabs", config_path),
    ["yabs.mono"] = f("%s/templates/yabs/mono.yabs", config_path),
    ["yabs.pom"] = f("%s/templates/yabs/pom.yabs", config_path),

    ["prj.kotlin"] = f("%s/templates/prj/prj.kotlin", config_path),
    ["prj.go"] = f("%s/templates/prj/prj.go", config_path),
    ["prj.cs"] = f("%s/templates/prj/prj.cs", config_path),
    ["prj.mono"] = f("%s/templates/prj/prj.mono", config_path),

    [".env.c"] = f("%s/templates/dotenv/c.dotenv", config_path),
    [".env.cpp"] = f("%s/templates/dotenv/cpp.dotenv", config_path),

    [".vars.aarch64-amd-2014.11"] = f("%s/templates/dotvars/vars.aarch64-amd-2014.11", config_path),
    [".vars.adobe_air_sdk"] = f("%s/templates/dotvars/vars.adobe_air_sdk", config_path),
    [".vars.android"] = f("%s/templates/dotvars/vars.android", config_path),
    [".vars.android-sdk-linux"] = f("%s/templates/dotvars/vars.android-sdk-linux", config_path),
    [".vars.arm-2013.11"] = f("%s/templates/dotvars/vars.arm-2013.11", config_path),
    [".vars.c"] = f("%s/templates/dotvars/vars.c", config_path),
    [".vars.clang"] = f("%s/templates/dotvars/vars.clang", config_path),
    [".vars.cmdline-tools"] = f("%s/templates/dotvars/vars.cmdline-tools", config_path),
    [".vars.cpp"] = f("%s/templates/dotvars/vars.cpp", config_path),
    [".vars.dotnet"] = f("%s/templates/dotvars/vars.dotnet", config_path),
    [".vars.esp-open-sdk"] = f("%s/templates/dotvars/vars.esp-open-sdk", config_path),
    [".vars.gcc"] = f("%s/templates/dotvars/vars.gcc", config_path),
    [".vars.gcc-arm-none-eabi-7-2018-q2-update"] = f("%s/templates/dotvars/vars.gcc-arm-none-eabi-7-2018-q2-update",
        config_path),
    [".vars.gradle"] = f("%s/templates/dotvars/vars.gradle", config_path),
    [".vars.java"] = f("%s/templates/dotvars/vars.java", config_path),
    [".vars.local"] = f("%s/templates/dotvars/vars.local", config_path),
}

local default_tbl = {
    ["yabs.android"] = ".yabs",
    ["yabs.mono"] = ".yabs",
    ["yabs.pom"] = ".yabs",

    ["prj.kotlin"] = ".prj",
    ["prj.go"] = ".prj",
    ["prj.cs"] = ".prj",
    ["prj.mono"] = ".prj",

    ["monitor_tex.sh"] = "monitor.sh",
    ["monitor_files.sh"] = "monitor.sh",

    ["Makefile.gnu99"] = "Makefile",
    ["Makefile.cansi"] = "Makefile",
    ["Makefile.cpp"] = "Makefile",
    ["Makefile.java"] = "Makefile",
    ["Makefile.latex"] = "latex.mk",

    [".projections.json"] = ".projections.json",
    ["gradle.projections.json"] = ".projections.json",
    ["cansi.projections.json"] = ".projections.json",
    ["cpp.projections.json"] = ".projections.json",

    [".vars.aarch64-amd-2014.11"] = ".vars",
    [".vars.adobe_air_sdk"] = ".vars",
    [".vars.android"] = ".vars",
    [".vars.android-sdk-linux"] = ".vars",
    [".vars.arm-2013.11"] = ".vars",
    [".vars.c"] = ".vars",
    [".vars.clang"] = ".vars",
    [".vars.cmdline-tools"] = ".vars",
    [".vars.cpp"] = ".vars",
    [".vars.dotnet"] = ".vars",
    [".vars.esp-open-sdk"] = ".vars",
    [".vars.gcc"] = ".vars",
    [".vars.gcc-arm-none-eabi-7-2018-q2-update"] = ".vars",
    [".vars.gradle"] = ".vars",
    [".vars.java"] = ".vars",
    [".vars.local"] = ".vars",

    [".env.c"] = ".env",
    [".env.cpp"] = ".env",
}

function M.handle_new_file()
    local file_name = vim.fn.expand("%:t")
    local template = choice_tbl[file_name]
    local new_name = default_tbl[file_name]

    if not template then
        return
    end

    if vim.fn.filereadable(template) ~= 1 then
        vim.notify("Template não encontrado: " .. template, vim.log.levels.ERROR)
        return
    end

    vim.cmd("silent keepalt 0read " .. vim.fn.fnameescape(template))
    vim.cmd("1delete _")
    vim.cmd([[silent! %s/{{pwd}}%/\=getcwd()/g]])

    if new_name then
        vim.cmd("file " .. new_name)
    end
end

return M
