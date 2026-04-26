return {
    {
        name = "local-csharpier",
        dir = vim.fn.stdpath("config"),
        ft = "cs",
        cmd = {
            "CsharpierFormat",
        },
        config = function()
            if vim.fn.executable("dotnet-csharpier") == 0 then
                return
            end

            local group = vim.api.nvim_create_augroup("CsharpierAuto", { clear = true })

            vim.api.nvim_create_user_command("CsharpierFormat", function()
                require("config.csharpier").format()
            end, {})

            vim.api.nvim_create_autocmd("BufWritePre", {
                group = group,
                pattern = "*.cs",
                callback = function(args)
                    require("config.csharpier").format(args.buf)
                end,
            })
        end,
    },
}
