-- ~/.config/nvim/lua/lsp/rust.lua
return {
    settings = {
        ["rust-analyzer"] = {
            checkOnSave = {
                command = "clippy",
            },
        },
    },
}
