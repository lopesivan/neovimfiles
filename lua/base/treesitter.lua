return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        config = function()
            require("config.treesitter").setup()

            -- equivalente ao install()
            local parsers = {
                "bash",
                "go",
                "gomod",
                "hcl",
                "html",
                "javascript",
                "json",
                "lua",
                "make",
                "markdown",
                "python",
                "regex",
                "toml",
                "typescript",
                "yaml",
                "zig",
            }

            require("nvim-treesitter").install(parsers)
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        dependencies = { "nvim-treesitter/nvim-treesitter" },

        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                    selection_modes = {
                        ["@parameter.outer"] = "v",
                        ["@function.outer"] = "V",
                        ["@class.outer"] = "<c-v>",
                    },
                    include_surrounding_whitespace = false,
                },
                move = { set_jumps = true },
            })
        end,

        keys = {
            -- seleção: funções
            {
                "of",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@function.outer", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar função (externa)",
            },
            {
                "if",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@function.inner", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar corpo da função (interna)",
            },

            -- seleção: classes
            {
                "oc",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@class.outer", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar classe (externa)",
            },
            {
                "ic",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@class.inner", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar conteúdo da classe (interna)",
            },

            -- swap parâmetros
            {
                "sn",
                function()
                    require("nvim-treesitter-textobjects.swap")
                        .swap_next("@parameter.inner")
                end,
                desc = "Trocar parâmetro com próximo",
            },
            {
                "sp",
                function()
                    require("nvim-treesitter-textobjects.swap")
                        .swap_previous("@parameter.inner")
                end,
                desc = "Trocar parâmetro com anterior",
            },

            -- navegação: funções
            {
                "]]",
                function()
                    require("nvim-treesitter-textobjects.move")
                        .goto_next_start("@function.outer", "textobjects")
                end,
                mode = { "n", "x", "o" },
                desc = "Ir para próxima função",
            },
            {
                "[[",
                function()
                    require("nvim-treesitter-textobjects.move")
                        .goto_previous_start("@function.outer", "textobjects")
                end,
                mode = { "n", "x", "o" },
                desc = "Ir para função anterior",
            },

            -- navegação: classes
            {
                "]m",
                function()
                    require("nvim-treesitter-textobjects.move")
                        .goto_next_start("@class.outer", "textobjects")
                end,
                mode = { "n", "x", "o" },
                desc = "Ir para próxima classe",
            },
            {
                "[m",
                function()
                    require("nvim-treesitter-textobjects.move")
                        .goto_previous_start("@class.outer", "textobjects")
                end,
                mode = { "n", "x", "o" },
                desc = "Ir para classe anterior",
            },

            -- seleção: condicionais (if/else)
            {
                "oi",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@conditional.outer", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar condicional (if/else completo)",
            },
            {
                "ii",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@conditional.inner", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar bloco interno do if",
            },

            -- seleção: loops
            {
                "ol",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@loop.outer", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar loop (for/while completo)",
            },
            {
                "il",
                function()
                    require("nvim-treesitter-textobjects.select")
                        .select_textobject("@loop.inner", "textobjects")
                end,
                mode = { "x", "o" },
                desc = "Selecionar corpo do loop",
            },
        }
    },

    {
        "numToStr/Comment.nvim",
        dependencies = { "JoosepAlviste/nvim-ts-context-commentstring" },
        keys = {
            { "gc",  mode = { "n", "v" } },
            { "gcc", mode = { "n", "v" } },
            { "gbc", mode = { "n", "v" } },
        },
        config = function(_, _)
            local opts = {
                ignore = "^$",
                pre_hook = require(
                    "ts_context_commentstring.integrations.comment_nvim"
                ).create_pre_hook(),
            }
            require("Comment").setup(opts)
        end,
    },

    -- Auto tag
    {
        "windwp/nvim-ts-autotag",
        event = "InsertEnter",
        config = function()
            require("nvim-ts-autotag").setup { enable = true }
        end,
    },

}

-- :TSInstall m4
