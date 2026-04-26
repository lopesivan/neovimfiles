return {
    {
        "stevearc/overseer.nvim",
        cond = function()
            local argv0 = vim.fn.argv(0)
            return not (argv0 ~= "" and vim.fn.isdirectory(argv0) == 1)
        end,
        cmd = {
            "OverseerRun",
            "OverseerShell",
            "OverseerOpen",
            "OverseerClose",
            "OverseerToggle",
            "OverseerTaskAction",
        },

        keys = {
            { "<F2>",        "<cmd>OverseerRestartLast<cr>", desc = "Repeat last" },
            { "<F3>",        "<cmd>OverseerRun<cr>",         desc = "Run" },
            { "<leader>ttr", "<cmd>OverseerRun<cr>",         desc = "Run" },
            { "<leader>tts", "<cmd>OverseerShell<cr>",       desc = "Shell Command" },
            { "<leader>tto", "<cmd>OverseerOpen<cr>",        desc = "Open" },
            { "<leader>ttq", "<cmd>OverseerClose<cr>",       desc = "Close" },
            { "<leader>ttt", "<cmd>OverseerToggle<cr>",      desc = "Toggle" },
            { "<leader>tta", "<cmd>OverseerTaskAction<cr>",  desc = "Task Action" },

        },
        config = function()
            require("config.overseer").setup()
            -- require("config.overseerMenu2Quick").setup()
        end,
    },
}
