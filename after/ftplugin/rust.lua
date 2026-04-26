-- Don't do comment stuffs when I use o/O
vim.opt_local.formatoptions:remove "o"

vim.g.VimuxPromptString = "rust"
vim.g.VimuxRunnerType = "window"
vim.g.VimuxRunnerName = "+RUST"
vim.g.VimuxCloseOnExit = 1

vim.g.projectionist_heuristics = {
    ["*.rs"] = {
        ["*.rs"] = {
            ["run"] = "lua require('config.nvim_dev').app('cargo', {'run','{file}'})",
            ["make"] = "cargo build",
            ["dispatch"] = "cargo clean",


            ["yabs_cargo_run"] = "run",
            ["yabs_cargo_build"] = "build",
            ["yabs_cargo_build_release"] = "release",

            ["yabs_cargo_clean"] = "clean",
            ["yabs_cargo_init"] = "init",
            ["yabs_cargo_doc"] = "doc",
            ["yabs_cargo_new"] = "new",
            ["yabs_cargo_add"] = "add",
            ["yabs_cargo_test"] = "test",
            ["yabs_cargo_install"] = "install",
            ["yabs_cargo_uninstall"] = "uninstall",


            ["async_run"] = "AsyncRun -mode=term -pos=tmux cargo run",
            ["quit"] = "call VimuxCloseRunner()",
            ["type"] = "rust",
        },
    },
}

local nmap = require("config.dispatch").nmap
--nmap { "b<CR>", "telescope", "build maneger" }
nmap { "<leader><CR>", "run", "nvim_dev Run" }
nmap { "r<CR>", "run", "nvim_dev Run" }
-- nmap { "m<CR>", "make", "Make" }
nmap { "<c-l>", 'dispatch', 'Dispatch' }

nmap { "<leader><leader><CR>", "async_run", "Async Run" }
nmap { "<leader><leader>q", "quit", "Close window" }

nmap { "<space><space>r", "yabs_cargo_run", "cargo run", "cargo run" }
nmap { "<space><space>b", "yabs_cargo_build", "cargo build", "cargo build" }
nmap { "<space><space>0", "yabs_cargo_build_release", "cargo build --release", "cargo build --release" }
nmap { "<space><space>c", "yabs_cargo_clean", "cargo clean", "cargo clean" }
nmap { "<space><space>ini", "yabs_cargo_init", "cargo init", "cargo init" }
nmap { "<space><space>ins", "yabs_cargo_install", "cargo install", "cargo install" }
nmap { "<space><space>d", "yabs_cargo_doc", "cargo doc", "cargo doc" }
nmap { "<space><space>n", "yabs_cargo_new", "cargo new", "cargo new" }
nmap { "<space><space>a", "yabs_cargo_add", "cargo add", "cargo add" }
nmap { "<space><space>t", "yabs_cargo_test", "cargo test", "cargo test" }
nmap { "<space><space>u", "yabs_cargo_uninstall", "cargo uninstall", "cargo uninstall" }
