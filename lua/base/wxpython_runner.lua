-- print("SPEC wxpython_runner.lua carregado")
-- wxpython_runner.lua
return {
    {
        name = "local-wxpython-runner",
        dir = string.format("%s-local/lazy/wxpython_runner", vim.fn.stdpath("config")),
        ft = "python",
        cmd = {
            "RunWxPython",
            "RunWxPythonFile",
        },
        keys = {
            {
                "<leader>rw",
                function()
                    require("config.wxpython_runner").run_current_file()
                end,
                desc = "Executa script Python com wxPython",
                ft = "python", -- 🔴 isso resolve
            },
        },
        config = function()
            require("config.wxpython_runner").setup({
                pyenv_version = "NEOVIM",
                python_site_packages = "python3.10/site-packages/wx",
                notify = true,
            })
        end,
    },
}
