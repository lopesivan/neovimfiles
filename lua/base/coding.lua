return {

    {
        "hinell/duplicate.nvim",
        keys = {
            { "<F13>", "<CMD>LineDuplicate -1<CR>", desc = "Shift F1 Line Duplicate -1" },
            { "<F14>", "<CMD>LineDuplicate +1<CR>", desc = "Shift F2 Line Duplicate +1" },
            {
                "<F13>",
                "<CMD>VisualDuplicate -1<CR>",
                mode = "v",
                desc = "Shift F1 Line Duplicate -1",
            },
            {
                "<F14>",
                "<CMD>VisualDuplicate +1<CR>",
                mode = "v",
                desc = "Shift F2 Line Duplicate +1",
            },
        },
    },

    {
        -- Some LSP servers are terribly inefficient at memory
        -- management and can easily take up gigabytes of RAM MBs
        -- if left unattended (just like VS Code huh?!). This
        -- plugin prevents excessive memory usage by stopping
        -- and restarting LSP servers automatically upon gaining
        "hinell/lsp-timeout.nvim",
        dependencies = { "neovim/nvim-lspconfig" },
    },

    {
        "lervag/vimtex",
        ft = "tex",
        config = function()
            vim.g.vimtex_view_method = "zathura"
            vim.g.tex_flavor = "latex"
            vim.opt.conceallevel = 2
        end,
    },

    -- {
    --   "kylechui/nvim-surround",
    --   event = "VeryLazy",
    --   opts = {},
    -- },

    {
        "andymass/vim-matchup",
        event = { "BufReadPost" },
        config = function()
            vim.g.matchup_matchparen_offscreen = { method = "popup" }
        end,
    },

    -- {
    --     "HampusHauffman/block.nvim",
    --     config = function()
    --         require("block").setup({})
    --     end
    -- },

}
