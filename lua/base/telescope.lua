return {
    {
        "nvim-telescope/telescope.nvim",
        cmd = "Telescope",

        dependencies = {
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build =
                "cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build",
            },
            "aaronhallaert/advanced-git-search.nvim",
            "nvim-telescope/telescope-dap.nvim",
            "nvim-telescope/telescope-file-browser.nvim",
            "lopesivan/telescope-project.nvim",
            "nvim-telescope/telescope-smart-history.nvim",
            "nvim-telescope/telescope-symbols.nvim",
            "nvim-telescope/telescope-ui-select.nvim",
            {
                "AckslD/nvim-neoclip.lua",
                config = function()
                    require("neoclip").setup()
                end,
            },
            {
                "nvim-telescope/telescope-frecency.nvim",
                dependencies = { "kkharji/sqlite.lua" },
            },
        },

        opts = function()
            local actions = require("telescope.actions")
            local previewers = require("telescope.previewers")

            return {
                defaults = {
                    mappings = {
                        i = {
                            ["<C-j>"] = actions.move_selection_next,
                            ["<C-k>"] = actions.move_selection_previous,
                            ["<C-n>"] = actions.cycle_history_next,
                            ["<C-p>"] = actions.cycle_history_prev,
                        },
                    },
                    file_previewer = previewers.vim_buffer_cat.new,
                    grep_previewer = previewers.vim_buffer_vimgrep.new,
                    qflist_previewer = previewers.vim_buffer_qflist.new,
                    history = {
                        path = vim.fn.stdpath("data") .. "/telescope_history.sqlite3",
                        limit = 100,
                    },
                },
                extensions = {
                    fzf = {},
                    frecency = {
                        db_safe_mode = false,
                    },
                },
            }
        end,

        config = function(_, opts)
            local telescope = require("telescope")
            telescope.setup(opts)

            for _, ext in ipairs({
                "yabs",
                "project",
                "neoclip",
                "fzf",
                "dap",
                "file_browser",
                "ui-select",
                "refactoring",
                "todo-comments",
                "smart_history",
                "harpoon",
                "frecency",
                "advanced_git_search",
            }) do
                pcall(telescope.load_extension, ext)
            end
        end,

        keys = function()
            local function tmap(fn, mode)
                return function()
                    require("config.telescope")[fn](mode)
                end
            end

            return {
                -- find files
                { "<leader>ff0",         tmap("find_files", "cwd"),          desc = "(cwd)" },
                { "<leader>ff1",         tmap("find_files", "file"),         desc = "(dir do arquivo)" },
                { "<leader>ffr",         tmap("find_files", "root"),         desc = "(root)" },
                { "<leader>ffc",         tmap("find_files", "config"),       desc = "(config)" },
                -- file browser
                { "<leader>fB0",         tmap("file_browser", "cwd"),        desc = "(cwd)" },
                { "<leader>fB1",         tmap("file_browser", "file"),       desc = "(dir do arquivo)" },
                { "<leader>fBr",         tmap("file_browser", "root"),       desc = "(root)" },
                { "<leader>fBc",         tmap("file_browser", "config"),     desc = "(config)" },
                -- live grep
                { "<leader><leader>gl0", tmap("live_grep", "cwd"),           desc = "(cwd)" },
                { "<leader><leader>gl1", tmap("live_grep", "file"),          desc = "(dir do arquivo)" },
                { "<leader><leader>glr", tmap("live_grep", "root"),          desc = "(root)" },
                { "<leader><leader>glc", tmap("live_grep", "config"),        desc = "(config)" },
                -- grep string
                { "<leader><leader>gg0", tmap("grep_string", "cwd"),         desc = "(cwd)" },
                { "<leader><leader>gg1", tmap("grep_string", "file"),        desc = "(dir do arquivo)" },
                { "<leader><leader>ggr", tmap("grep_string", "root"),        desc = "(root)" },
                { "<leader><leader>ggc", tmap("grep_string", "config"),      desc = "(config)" },
                -- grep last search
                { "<leader><leader>gs0", tmap("grep_last_search", "cwd"),    desc = "(cwd)" },
                { "<leader><leader>gs1", tmap("grep_last_search", "file"),   desc = "(dir do arquivo)" },
                { "<leader><leader>gsr", tmap("grep_last_search", "root"),   desc = "(root)" },
                { "<leader><leader>gsc", tmap("grep_last_search", "config"), desc = "(config)" },

                -- outros
                {
                    "<leader>tcd",
                    function()
                        require("telescope.builtin").diagnostics()
                    end,
                    desc = "diagnostic",
                },
                {
                    "<leader>gg",
                    function()
                        require("telescope.builtin").git_files()
                    end,
                    desc = "Git Files",
                },
                {
                    "<leader>fb",
                    function()
                        require("telescope.builtin").buffers()
                    end,
                    desc = "Buffers",
                },
                {
                    "<leader>fh",
                    function()
                        require("telescope.builtin").help_tags()
                    end,
                    desc = "Help",
                },
                {
                    "<leader>fo",
                    function()
                        require("config.telescope").oldfiles()
                    end,
                    desc = "frecency",
                },
                {
                    "<leader>fr",
                    function()
                        require("config.telescope").redis_list()
                    end,
                    desc = "Redis",
                },
                {
                    "<leader>E",
                    function()
                        require("config.telescope").my_examples()
                    end,
                    desc = "My Examples",
                },
                {
                    "<leader>fs",
                    function()
                        require("config.ripgrep").run()
                    end,
                    desc = "Live Grep with shortcuts",
                },
            }
        end,
    },
}
