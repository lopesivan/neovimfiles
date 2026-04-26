-- substituir_palavra.lua

return {
    {
        name = "local-substituir-palavra",
        dir = vim.fn.stdpath("config"),
        keys = {
            {
                "<leader>sr",
                function()
                    require("config.substituir_palavra").substituir_palavra_abaixo()
                end,
                desc = "Substituir palavra abaixo",
            },
        },
    },
}
