-- if_new_file_is.lua - if_new_file_is
-- Maintainer: Ivan Lopes
-- ~/.config/nvim/after/plugin

local group = vim.api.nvim_create_augroup("IfNewFileIs", { clear = true })

vim.api.nvim_create_autocmd("BufNewFile", {
  group = group,
  pattern = "*",
  callback = function()
    local file_name = vim.fn.expand("%")

    local f = string.format

        -- stylua: ignore
        local choice_tbl = {
            ["bootstrap"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "autotools",
                file_name),
            ["autogen.sh"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "autotools",
                file_name),
            [".solution.toml"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "config",
                "solution.toml"),
            [".clangd"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "cpp",
                "clangd"),
            [".clang-format"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "cpp",
                "clang-format"),
            [".csharpierrc.json"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "cs",
                "csharpierrc.json"),
            [".cmake-format.yaml"] = f(
                "%s/templates/%s/%s",
                vim.fn.stdpath "config",
                "yaml",
                "cmake-format.yaml"),

            -- sh
            ["monitor_tex.sh"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "sh", file_name),
            ["monitor_files.sh"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "sh", file_name),
            -- makefile
            ["Makefile.gnu99"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "make", file_name),
            ["Makefile.latex"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "make", file_name),
            ["Makefile.cansi"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "make", file_name),
            ["Makefile.cpp"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "make", file_name),
            ["Makefile.java"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "make", file_name),

            -- meus dados
            ["eu.uerj"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "eu", file_name),

            ["astyle.cfg"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "c", file_name),
            -- android
            ["local.properties"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "android", file_name),
            ["custom_rules.xml"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "android", file_name),
            ["build.xml"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "android", file_name),
            ["build.sh"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "android", file_name),
            ["automake.sh"] = f("%s/templates/%s", vim.fn.stdpath "config", file_name),

            -- projectionist
            [".projections.json"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "json", file_name),
            ["gradle.projections.json"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "json", file_name),
            ["cansi.projections.json"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "json", file_name),
            ["cpp.projections.json"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "json", file_name),

            -- yabs
            ["yabs.android"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "yabs", "android.yabs"),
            ["yabs.mono"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "yabs", "mono.yabs"),
            ["yabs.pom"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "yabs", "pom.yabs"),

            -- projetos
            ["prj.kotlin"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "prj", file_name),
            ["prj.go"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "prj", file_name),
            ["prj.cs"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "prj", file_name),
            ["prj.mono"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "prj", file_name),

            -- env
            [".env.c"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotenv", "c.dotenv"),
            [".env.cpp"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotenv", "cpp.dotenv"),

            -- vars
            [".vars.aarch64-amd-2014.11"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars",
                "vars.aarch64-amd-2014.11"),
            [".vars.adobe_air_sdk"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.adobe_air_sdk"),
            [".vars.android"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.android"),
            [".vars.android-sdk-linux"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars",
                "vars.android-sdk-linux"),
            [".vars.arm-2013.11"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.arm-2013.11"),
            [".vars.c"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.c"),
            [".vars.clang"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.clang"),
            [".vars.cmdline-tools"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.cmdline-tools"),
            [".vars.cpp"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.cpp"),
            [".vars.dotnet"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.dotnet"),
            [".vars.esp-open-sdk"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.esp-open-sdk"),
            [".vars.gcc"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.gcc"),
            [".vars.gcc-arm-none-eabi-7-2018-q2-update"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars",
                "vars.gcc-arm-none-eabi-7-2018-q2-update"),
            [".vars.gradle"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.gradle"),
            [".vars.java"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.java"),
            [".vars.local"] = f("%s/templates/%s/%s", vim.fn.stdpath "config", "dotvars", "vars.local"),
        }

    local default_tbl = {
      -- ["clangd"] = ".clangd",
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

    local template = choice_tbl[file_name]
    local name = default_tbl[file_name]

    if template then
      -- vim.cmd("0r " .. template)
      local cmd = string.format("e! | r %s | 1d", template)
      vim.api.nvim_command(cmd)
      -- pwd => {{pwd}}%
      vim.cmd([[ silent! %s/{{pwd}}%/\=getcwd()/g ]])

      if name then
        vim.cmd("0f")
        print(name)
        vim.cmd("file " .. name)
      end
    end
  end,
})
-- vim: fdm=marker nowrap sw=4 sts=4 et
