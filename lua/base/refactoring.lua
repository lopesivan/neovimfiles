-- refactoring.lua
return {
    -- Refactoring
    {
        "ThePrimeagen/refactoring.nvim",
        keys = { [[<leader>r]] },
        dependencies = { "nvim-telescope/telescope.nvim" },
        config = function()
            require("config.refactoring").setup()
        end,
    }
}
