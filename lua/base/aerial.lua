-- lua/base/Aerial.lua

return {
    {
        "stevearc/aerial.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            {
                "<leader>vv",
                "<cmd>AerialToggle right<cr>",
                desc = "Toggle Aerial",
            },
            {
                "<leader>vs",
                "<cmd>AerialNavToggle<cr>",
                desc = "Toggle Aerial Nav",
            },
        },
        opts = function()
            local i = require("config.ui.icons")

            return {
                backends = { "lsp", "treesitter", "markdown", "man" },

                layout = {
                    default_direction = "right",
                    min_width = 30,
                    resize_to_content = true,
                    preserve_equality = false,
                },

                attach_mode = "window",
                close_automatic_events = {},
                open_automatic = false,
                highlight_on_hover = true,
                highlight_on_jump = 300,
                manage_folds = false,
                link_folds_to_tree = false,
                link_tree_to_folds = true,
                show_guides = true,

                guides = {
                    mid_item = "├─▸ ",
                    last_item = "╰─▸ ",
                    nested_top = "│ ",
                    whitespace = "  ",
                },

                keymaps = {
                    ["?"] = "actions.show_help",
                    ["g?"] = "actions.show_help",
                    ["<CR>"] = "actions.jump",
                    ["o"] = "actions.jump",
                    ["<2-LeftMouse>"] = "actions.jump",
                    ["<C-v>"] = "actions.jump_vsplit",
                    ["<C-s>"] = "actions.jump_split",
                    ["p"] = "actions.scroll",
                    ["<C-j>"] = "actions.down_and_scroll",
                    ["<C-k>"] = "actions.up_and_scroll",
                    ["{"] = "actions.prev",
                    ["}"] = "actions.next",
                    ["[["] = "actions.prev_up",
                    ["]]"] = "actions.next_up",
                    ["q"] = "actions.close",
                    ["O"] = "actions.tree_toggle",
                    ["za"] = "actions.tree_toggle",
                    ["zr"] = "actions.tree_increase_fold_level",
                    ["zm"] = "actions.tree_decrease_fold_level",
                    ["zx"] = "actions.tree_sync_folds",
                    ["zR"] = "actions.tree_set_fold_level",
                    ["zM"] = "actions.tree_set_fold_level",
                    ["a"] = "actions.code_action",
                    ["r"] = "actions.rename",
                },

                icons = {
                    Array = i.lang.type or "󰅪",
                    Boolean = i.lang.type or "󰨙",
                    Class = i.lang.class,
                    Constant = i.lang.constant,
                    Constructor = i.lang.method or i.lang.subroutine,
                    Enum = i.lang.enum,
                    EnumMember = i.lang.enumerator,
                    Event = i.lang.augroup or "",
                    Field = i.lang.field,
                    File = i.lang.default,
                    Function = i.lang["function"] or i.lang.func,
                    Interface = i.lang.interface,
                    Key = i.lang.property or "󰌆",
                    Method = i.lang.method,
                    Module = i.lang.module,
                    Namespace = i.lang.namespace,
                    Null = i.lang.default,
                    Number = i.lang.constant or "󰎠",
                    Object = i.lang.type or "󰅩",
                    Operator = i.lang.default,
                    Package = i.lang.package or i.lang.packages,
                    Property = i.lang.property,
                    String = i.lang.constant or "󰉿",
                    Struct = i.lang.struct,
                    TypeParameter = i.lang.typeParameter,
                    Variable = i.lang.variable,
                },

                filter_kind = false,
            }
        end,
        config = function(_, opts)
            require("aerial").setup(opts)
        end,
    },
}
