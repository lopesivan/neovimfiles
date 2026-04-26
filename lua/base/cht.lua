-- cht.lua
return {
    {
        name = "local-cht",
        dir = vim.fn.stdpath("config"),
        lazy = false,
        config = function()
            require("config.cht").setup({
                win = {
                    split = "belowright vsplit",
                    width = 90,
                },
                ui = {
                    select_prompt = "Select a cheatsheet:",
                    notify = true,
                },
                cache = {
                    enabled = true,
                    ttl_ms = 5 * 60 * 1000,
                },
            })
        end,
        keys = {
            {
                "<leader>ch",
                "<cmd>Cht<cr>",
                desc = "cht.sh",
            },
        },
    },
}
