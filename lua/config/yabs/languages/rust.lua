return {
    tasks = {
        run = {
            command = "cargo run",
            output = "quickfix",
        },

        build = {
            command = "cargo build",
            output = "quickfix",
            desc = "    ⚪⚪⚪  Compila DEBUG    ",
        },

        release = {
            command = "cargo build --release",
            output = "quickfix",
            desc = "     🟢🟢🟢 Compila RELEASE",
        },

        clean = {
            command = "cargo clean",
            output = "quickfix",
            desc = "♻️ Remove artefatos de compilação (pasta target)",
        },

        init = {
            command = "cargo init",
            output = "quickfix",
            desc = "💡 Inicializa um novo projeto Rust",
        },

        doc = {
            command = "cargo doc",
            output = "quickfix",
            desc = "📚 Gera documentação para o projeto",
        },

        new = {
            command = "cargo new",
            output = "quickfix",
        },

        add = {
            command = "cargo add",
            output = "quickfix",
        },

        test = {
            command = "cargo test",
            output = "quickfix",
        },

        install = {
            command = "cargo install",
            output = "quickfix",
        },

        uninstall = {
            command = "cargo uninstall",
            output = "quickfix",
        },
    },
}
