return {
    {
        "tamago324/lir.nvim",
        lazy = false,
        dependencies = {
            "tamago324/lir-git-status.nvim",
            {
                "tamago324/lir-mmv.nvim",
                cond = function()
                    return vim.fn.executable("mmv") == 1
                end,
            },
            "nvim-tree/nvim-web-devicons",
        },

        config = function()
            local ok, lir = pcall(require, "lir")
            if not ok then
                return
            end

            -- devicons
            local has_devicons, devicons = pcall(require, "nvim-web-devicons")
            if has_devicons then
                devicons.set_icon({
                    lir_folder_icon = {
                        icon = "",
                        color = "#7ebae4",
                        name = "LirFolderNode",
                    },
                })
            end

            local actions = require("lir.actions")
            local mark_actions = require("lir.mark.actions")
            local clipboard_actions = require("lir.clipboard.actions")
            local get_context = require("lir.vim").get_context
            local has_mmv, mmv_actions = pcall(require, "lir.mmv.actions")

            --------------------------------------------------
            -- Funções auxiliares
            --------------------------------------------------

            local function git_untrack_marked_files()
                local context = lir.get_context()
                local marked_files = context:get_marked_items()

                for _, file in ipairs(marked_files) do
                    vim.fn.system({ "git", "reset", file.fullpath })
                end

                actions.reload()
            end

            local function git_add_marked_files()
                local context = lir.get_context()
                local marked_files = context:get_marked_items()

                for _, file in ipairs(marked_files) do
                    vim.fn.system({ "git", "add", file.fullpath })
                end

                actions.reload()
            end

            local function remove_marked_files()
                local context = lir.get_context()
                local marked_files = context:get_marked_items()

                for _, file in ipairs(marked_files) do
                    os.remove(file.fullpath)
                end

                actions.reload()
            end

            local function cut_or_copy(action)
                local ctx = get_context()
                local marked = ctx:get_marked_items()

                if #marked == 0 then
                    mark_actions.toggle_mark()
                end

                clipboard_actions[action]()
            end

            local Wrappers = {}

            Wrappers.cut = function()
                cut_or_copy("cut")
            end

            Wrappers.copy = function()
                cut_or_copy("copy")
            end

            --------------------------------------------------
            -- Setup principal
            --------------------------------------------------

            lir.setup({
                show_hidden_files = true,

                devicons = {
                    enable = true,
                    highlight_dirname = true,
                },

                mappings = {
                    ["<CR>"] = actions.edit,
                    ["_"] = actions.up,

                    ["q"] = actions.quit,
                    ["k"] = actions.mkdir,
                    ["N"] = actions.newfile,
                    ["rn"] = actions.rename,
                    ["yy"] = actions.yank_path,
                    ["@"] = actions.cd,
                    ["."] = actions.toggle_show_hidden,
                    ["dd"] = actions.delete,

                    ["<C-d>"] = remove_marked_files,
                    ["<C-a>"] = git_add_marked_files,
                    ["<C-u>"] = git_untrack_marked_files,

                    ["<space>"] = function()
                        mark_actions.toggle_mark()
                        vim.cmd("normal! j")
                    end,

                    c = clipboard_actions.copy,
                    x = Wrappers.cut,
                    ["p"] = clipboard_actions.paste,

                    ["M"] = (has_mmv and mmv_actions.mmv) or nil,
                },
            })

            --------------------------------------------------
            -- Keymaps globais
            --------------------------------------------------

            vim.keymap.set("n", "<leader>cd", function()
                vim.cmd("cd " .. vim.fn.expand("%:p:h"))
                print("Diretório atual: " .. vim.fn.getcwd())
            end, { desc = "Mudar para diretório do arquivo atual" })

            vim.keymap.set("n", "_", function()
                local dir = vim.fn.expand("%:h")
                if dir == "" then
                    vim.cmd("edit .")
                else
                    vim.cmd("edit " .. dir)
                end
            end, { noremap = true, desc = "Abrir diretório do arquivo atual" })
        end,
    },
}
