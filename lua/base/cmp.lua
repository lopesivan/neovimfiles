-- /home/ivan/.config/nvim-ide/neovim-pde/lua/base
--
return {
    {
        "hrsh7th/nvim-cmp",
        lazy = false,
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-emoji",
            "lopesivan/cmp-jptemplate",
            "lopesivan/nvim-jptemplate",
            "quangnguyen30192/cmp-nvim-ultisnips",
            "onsails/lspkind.nvim",
        },
        opts = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            local compare = require("cmp.config.compare")
            local lspkind = require("lspkind")

            local source_names = {
                ultisnips = "(Ult)",
                nvim_lsp = "(LSP)",
                luasnip = "(LuaSnip)",
                jptemplate = "[JP]",
                buffer = "(Buffer)",
                path = "(Path)",
                emoji = "(emoji)",
            }

            local duplicates = {
                buffer = 1,
                path = 1,
                nvim_lsp = 0,
                luasnip = 1,
            }

            local function format_item(entry, item)
                item.menu = source_names[entry.source.name]
                item.dup = duplicates[entry.source.name] or 0
                return item
            end

            return {
                completion = {
                    completeopt = "menu,menuone,noinsert",
                },

                sorting = {
                    priority_weight = 2,
                    comparators = {
                        compare.offset,
                        compare.exact,
                        compare.score,
                        compare.recently_used,
                        compare.locality,
                        compare.kind,
                        compare.sort_text,
                        compare.length,
                        compare.order,
                    },
                },

                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },

                mapping = {
                    ["<C-n>"] = cmp.mapping.select_next_item({
                        behavior = cmp.SelectBehavior.Insert,
                    }),
                    ["<C-p>"] = cmp.mapping.select_prev_item({
                        behavior = cmp.SelectBehavior.Insert,
                    }),
                    ["<C-y>"] = cmp.mapping(
                        cmp.mapping.confirm({
                            behavior = cmp.ConfirmBehavior.Insert,
                            select = true,
                        }),
                        { "i", "c" }
                    ),
                },

                sources = cmp.config.sources({
                    { name = "nvim_lsp",   group_index = 1,   keyword_length = 3 },
                    { name = "luasnip",    group_index = 1,   keyword_length = 1 },
                    { name = "ultisnips",  group_index = 1,   keyword_length = 1 },
                    { name = "emoji",      group_index = 1,   keyword_length = 3 },
                    { name = "jptemplate", keyword_length = 3 },
                    {
                        name = "buffer",
                        group_index = 2,
                        keyword_length = 3,
                        option = {
                            get_bufnrs = function()
                                return vim.api.nvim_list_bufs()
                            end,
                        },
                    },
                    { name = "path", group_index = 2, keyword_length = 3 },
                }),

                formatting = {
                    fields = { "abbr", "kind", "menu" },
                    format = lspkind.cmp_format({
                        mode = "symbol",
                        maxwidth = 65,
                        ellipsis_char = "...",
                        show_labelDetails = true,
                        before = format_item,
                    }),
                },

                entries = {
                    name = "custom",
                    vertical_positioning = "auto",
                },

                experimental = {
                    hl_group = "LspCodeLens",
                    ghost_text = {},
                },

                window = {
                    documentation = {
                        border = {
                            "╭",
                            "─",
                            "╮",
                            "│",
                            "╯",
                            "─",
                            "╰",
                            "│",
                        },
                    },
                },
            }
        end,
    },

    {
        "L3MON4D3/LuaSnip",
        build = "make install_jsregexp",
        dependencies = {
            {
                "rafamadriz/friendly-snippets",
                config = function()
                    require("luasnip.loaders.from_vscode").lazy_load()

                    local snippets_folder = vim.fn.stdpath("config") .. "/LuaSnip"
                    require("luasnip.loaders.from_lua").lazy_load({
                        paths = { snippets_folder },
                    })
                end,
            },
            {
                "honza/vim-snippets",
                config = function()
                    require("luasnip.loaders.from_snipmate").lazy_load()
                    require("luasnip").filetype_extend("all", { "_" })
                end,
            },
        },
        opts = {
            history = true,
            delete_check_events = "TextChanged",
        },
        config = function(_, opts)
            require("luasnip").setup(opts)
            require("config.luasnip").setup()
        end,
    }
}
