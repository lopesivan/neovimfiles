return {
    {
        "ray-x/lsp_signature.nvim",
        event = "InsertEnter",
        opts = {
            -- cfg options
        },
    },
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            { "j-hui/fidget.nvim", branch = "main", config = true },
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "b0o/schemastore.nvim",
            "Hoffs/omnisharp-extended-lsp.nvim",
        },

        config = function(plugin, opts)
            local opts = {
                servers = {
                    -- yaml
                    yamlls = require("lsp.yaml_ls"),

                    -- c#
                    -- omnisharp_mono = require("lsp.omnisharp"),

                    -- c#
                    -- omnisharp_mono = require("lsp.omnisharp_mono"),

                    -- json
                    jsonls = require("lsp.json_ls"),

                    -- Lua
                    lua_ls = require("lsp.lua_ls"),

                    -- Rust
                    rust_analyzer = require("lsp.rust"),

                    -- Python
                    pyright = require("lsp.pyright"),

                    ruff = require("lsp.ruff"),
                },
                setup = {},
                format = {
                    timeout_ms = 3000,
                },
            }

            require("base.lsp.servers").setup(plugin, opts)
            -- 👈 ADICIONE ESTA LINHA AQUI PARA CARREGAR A CONFIGURAÇÃO MANUAL
            -- require("lsp.roslyn")
            -- 👈 ADICIONE ESTA LINHA AQUI PARA CARREGAR A CONFIGURAÇÃO MANUAL
        end,
    },
    {
        "williamboman/mason.nvim",
        build = ":MasonUpdate",
        cmd = "Mason",
        opts = {
            ui = {
                icons = {
                    package_installed = "💊",
                    package_pending = "💚",
                    package_uninstalled = "💔",
                },
            },


            ensure_installed = {
                "autopep8",
                -- "autotools-language-server",
                "bash-language-server",
                "black",
                "clangd",
                "cmakelang",
                "cmake-language-server",
                "codelldb",
                -- "csharp-language-server",
                "debugpy",
                "delve",
                "emmet-language-server",
                "flake8",
                "goimports",
                "google-java-format",
                "gopls",
                -- "java-language-server",
                "jq",
                "js-debug-adapter", -- TypeScript / JavaScript
                "julia-lsp",
                -- "kotlin-language-server",
                "ktlint",
                "luacheck",
                "lua-language-server",
                "marksman",
                -- "matlab-language-server",
                -- "omnisharp",
                -- "omnisharp-mono",
                "pyright",
                "rust-analyzer",
                "shellcheck",
                "shfmt",
                -- "stylua",
                "typescript-language-server",
                "vim-language-server",
                "yamlfmt",
                "yaml-language-server",
                "yq",
            },
        },
        config = function(_, opts)
            require("mason").setup(opts)
            local mr = require("mason-registry")
            local function ensure_installed()
                for _, tool in ipairs(opts.ensure_installed) do
                    local p = mr.get_package(tool)
                    if not p:is_installed() then
                        p:install()
                    end
                end
            end
            if mr.refresh then
                mr.refresh(ensure_installed)
            else
                ensure_installed()
            end
        end,
    },
    {
        "nvimtools/none-ls.nvim",
        -- lazy = false,
        dependencies = {
            "mason.nvim",
            "nvimtools/none-ls-extras.nvim",
        },
    },
}
