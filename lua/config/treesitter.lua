local M = {}

function M.setup()
    vim.api.nvim_create_augroup("custom-treesitter", { clear = true })

    require("nvim-treesitter.install").prefer_git = true
    require("nvim-treesitter.install").compilers = {
        "gcc",
        "g++",
        "cc",
        "clang",
    }

    require("nvim-treesitter").setup {
        -- ensure_install = { "c", "cpp", "lua", "vim", "vimdoc" },
    }
end

return M
