-- print("SPEC bakefile_runner carregado")
--
--:lua print(vim.inspect(require("lazy.core.config").plugins["local-bakefile-runner"]))
--nil
--:lua print(vim.inspect(require("lazy.core.config").plugins["local-wxpython-runner"]))
--OK
--:lua print(vim.inspect(require("lazy.core.config").plugins["nome"]))
return {
    {
        name = "local-bakefile-runner",
        dir = string.format("%s-local/lazy/bakefile_runner", vim.fn.stdpath("config")),
        ft = "bakefile",
        cmd = {
            "RunBakefile",
            "RunBakefileFormat",
        },
        keys = {
            {
                "<leader>rb",
                function()
                    require("config.bakefile_runner").run_current_file()
                end,
                desc = "Executa Bakefile e gera Makefile",
                ft = "bakefile",
            },
        },
        config = function()
            local home = os.getenv("HOME")
            local wx_version = "3.2.4"
            local base = home .. "/.local/wxwidgets"

            require("config.bakefile_runner").setup({
                wx_install_dir = string.format("%s/linux-wx-%s", base, wx_version),
                wx_source_dir = string.format("%s/wxWidgets-%s-linux", base, wx_version),
                python_version = "2.7.18",
                default_output_format = "gnu",
                notify = true,
            })
        end,
    },
}
