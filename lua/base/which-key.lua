return {
    {
        "folke/which-key.nvim",
        dependencies = {
            "echasnovski/mini.icons",
            "nvim-tree/nvim-web-devicons",
        },
        event = "VeryLazy",
        opts = {
            show_help = true,
            show_keys = true,
            notify = false,
            icons = {
                mappings = false,
                rules = false,
                breadcrumb = "►",
                separator = "►",
                ellipsis = ".",
                keys = {
                    Up = "↑ ",
                    Down = "↓ ",
                    Left = "← ",
                    Right = "→ ",
                    C = "^-",
                    M = "m-",
                    D = "dd",
                    S = "s-",
                    CR = "cr",
                    Esc = "esc ",
                    ScrollWheelDown = "v",
                    ScrollWheelUp = "^ ",
                    NL = "nl",
                    BS = "bs",
                    Space = "_",
                    Tab = ">>",
                    F1 = "f1",
                    F2 = "f2",
                    F3 = "f3",
                    F4 = "f4",
                    F5 = "f5",
                    F6 = "f6",
                    F7 = "f7",
                    F8 = "f8",
                    F9 = "f9",
                    F10 = "f10",
                    F11 = "f11",
                    F12 = "f12",
                },
            },
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)

            --------------------------------------------------------------------
            -- SEU BLOCO GLOBAL (igual ao que você já tinha com wk.add)
            --------------------------------------------------------------------
            wk.add({
                {
                    mode = { "n" },

                    -- Grupos
                    { "<leader>g", group = "Git" },
                    { "<leader>gd", group = "Diff / Dry" },
                    { "<leader>gh", group = "Gedit" },
                    { "<leader>gl", group = "ls" },
                    { "<leader>gm", group = "Merge / Cat" },
                    { "<leader>gmca", group = "Cat" },
                    { "<leader>gmcat", group = "Cat" },
                    { "<leader>gmc", group = "Cat" },
                    { "<leader>gn", group = "New" },
                    { "<leader>gr", group = "Restaurar" },
                    { "<leader>gw", group = "Worktree" },
                    { "<leader>gx", group = "Stash" },

                    { "<leader>b", group = "Buffer" },
                    { "<leader>h", group = "Harpoon" },
                    { "<leader>hf", group = "Nav File" },
                    { "<leader>hs", group = "Send Command" },
                    { "<leader>m", group = "Math" },
                    { "<leader>n", group = "New / Nrr / Noice" },
                    { "<leader>nn", group = "Noice" },
                    { "<leader>o", group = "Open" },
                    { "<leader>p", group = "Playground" },
                    { "<leader>r", group = "Refactor" },
                    { "<leader>tt", group = "Overseer" },
                    { "<leader>x", group = "Trouble" },

                    { "<leader>ff", group = "Find Files" },
                    { "<leader><leader>g", group = "Grep" },
                    { "<leader>fB", group = "File Browser" },

                    { "<leader><leader>gg", group = "Grep String" },
                    { "<leader><leader>gs", group = "grep last search" },
                    { "<leader><leader>gl", group = "Live Grep" },

                    { "<leader><leader>s", group = "Swrround" },

                    -- Buffers
                    { "<leader>bo", "<cmd>%bd|e#<cr>", desc = "Close all buffers but current" },

                    -- Terminal / Open
                    { "<c-b>", "<cmd>Spawn<cr>", desc = "🐚 Open terminal" },
                    { "<leader>ot", "<cmd>Spawn<cr>", desc = "🐚 Open terminal" },
                    { "<leader>cn", ":botright terminal<cr>", desc = "💻 new terminal" },
                    { "<leader>cR", ":split term://R<cr>", desc = "💻 new R terminal" },
                    { "<leader>cJ", ":split term://julia<cr>", desc = "💻 new Julia terminal" },
                    {
                        "<leader>cs",
                        function()
                            require("config.repl").set_job_id()
                        end,
                        desc = "⚓ set terminal",
                    },

                    -- Quickfix / Location
                    { "<leader>Q", "<cmd>lclose<cr>", desc = "L Close" },
                    { "<leader>q", "<cmd>cclose<cr>", desc = "C Close" },

                    -- New File helpers
                    {
                        "<leader>N",
                        string.format(
                            "<cmd>luafile %s/%s<cr>",
                            vim.fn.stdpath("config"),
                            "lua/libuv/new_file_plenary_async.lua"
                        ),
                        desc = "🆕 New File",
                        noremap = false,
                        nowait = true,
                    },
                    {
                        "<leader>nf",
                        string.format(
                            "<cmd>luafile %s/%s<cr>",
                            vim.fn.stdpath("config"),
                            "lua/libuv/new_file_plenary_async.lua"
                        ),
                        desc = "🆕 New File",
                        noremap = false,
                        nowait = true,
                    },

                    -- Open: templates / exemplos / yabs
                    {
                        "<leader>o1",
                        string.format("<cmd>luafile %s/%s<cr>", vim.fn.stdpath("config"), "lua/config/my_template.lua"),
                        desc = "🐝 Open template",
                        noremap = false,
                        nowait = true,
                    },
                    {
                        "<leader>o2",
                        string.format("<cmd>luafile %s/%s<cr>", vim.fn.stdpath("config"), "lua/config/my_examples.lua"),
                        desc = "🐞 Open examples",
                        noremap = false,
                        nowait = true,
                    },
                    {
                        "<leader>oy",
                        "<cmd>Telescope yabs tasks<cr>",
                        desc = "🦂 Open yabs",
                        noremap = false,
                        nowait = true,
                    },
                    {
                        "<leader>y",
                        "<cmd>Telescope yabs tasks<cr>",
                        desc = "🦂 Open yabs",
                        noremap = false,
                        nowait = true,
                    },

                    -- REPL / Code
                    {
                        "<leader>e",
                        "<cmd>lua require('config.repl').set_command()<cr>",
                        desc = "⚙️ Set current cell to send",
                    },
                    {
                        "<leader>j",
                        "<cmd>lua require('config.repl').set_job_command()<cr>",
                        desc = "Define command in input",
                    },
                    {
                        "<leader>X",
                        "<cmd>lua require('config.repl').send_to_term()<cr>",
                        desc = "🔥 Send selected command to terminal",
                    },

                    -- Noice
                    { "<leader>nns", "<cmd>NoiceLast<CR>",    desc = "Noice Show",    noremap = false, nowait = true },
                    { "<leader>nnd", "<cmd>NoiceDisable<CR>", desc = "Noice Disable", noremap = false, nowait = true },

                    -- Treesitter Playground
                    {
                        "<leader>pg",
                        "<cmd>InspectTree<CR>",
                        desc = "🌳Tree Sitter Playground",
                        noremap = false,
                        nowait = true,
                    },
                    { "<leader>pe", "<cmd>EditQuery<CR>", desc = "💊Edit Query", noremap = false, nowait = true },

                    -- Math / Jupyter
                    {
                        "<leader>mm",
                        function()
                            require("libuv.my_programs").startup()
                        end,
                        desc = "🧰 My program tools",
                    },
                    {
                        "<leader>mj",
                        function()
                            require("libuv.jupyter").startup()
                        end,
                        desc = "🪐 Jupyter",
                    },
                },

                -- VISUAL específico (não herda o modo acima)
                {
                    "<leader>e",
                    ":lua require('config.repl').set_vcommand()<CR>",
                    mode = "v",
                    desc = "📥Set current cell's to send",
                },
            })
        end,
    },
}
