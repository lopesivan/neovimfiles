return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio",
        "williamboman/mason.nvim",
        "jay-babu/mason-nvim-dap.nvim",
        "jbyuki/one-small-step-for-vimkind",
    },
    config = function()
        local dap = require("dap")
        local ui = require("dapui")

        require("mason-nvim-dap").setup({
            automatic_setup = true,
            handlers = {},
            ensure_installed = { "delve" },
        })

        -- C / C++ (gdb)
        dap.adapters.gdb = {
            type = "executable",
            command = "gdb",
            args = { "-i", "dap" },
        }

        dap.configurations.c = {
            {
                type = "gdb",
                request = "launch",
                name = "Launch file",
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                end,
                cwd = "${workspaceFolder}",
                stopAtBeginningOfMainSubprogram = false,
            },
            {
                type = "gdb",
                request = "launch",
                name = "Launch file (with args)",
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                end,
                args = function()
                    local args = vim.fn.input("Arguments: ")
                    return vim.split(args, " ", { trimempty = true })
                end,
                cwd = "${workspaceFolder}",
                stopAtBeginningOfMainSubprogram = false,
            },
            {
                type = "gdb",
                request = "attach",
                name = "Attach to process",
                processId = function()
                    return vim.fn.input("PID: ")
                end,
                cwd = "${workspaceFolder}",
            },
        }

        -- C++ usa as mesmas configs do C
        dap.configurations.cpp = dap.configurations.c

        -- Rust
        dap.adapters.codelldb = {
            type = "server",
            port = "${port}",
            executable = {
                command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
                args = { "--port", "${port}" },
            },
        }

        dap.configurations.rust = {
            {
                type = "codelldb",
                request = "launch",
                name = "Launch file",
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
                end,
                cwd = "${workspaceFolder}",
                stopOnEntry = false,
            },
        }

        -- Java
        dap.adapters.java = function(callback)
            callback({
                type = "server",
                host = "127.0.0.1",
                port = 5005,
            })
        end

        dap.configurations.java = {
            {
                type = "java",
                request = "attach",
                name = "Debug (attach) - Remote",
                hostName = "127.0.0.1",
                port = 5005,
            },
        }

        -- TypeScrit
        dap.adapters["pwa-node"] = {
            type = "server",
            host = "127.0.0.1",
            port = "${port}",
            executable = {
                command = vim.fn.stdpath("data") .. "/mason/bin/js-debug-adapter",
                args = { "${port}" },
            },
        }

        dap.configurations.typescript = {
            {
                type = "pwa-node",
                request = "launch",
                name = "Launch file",
                program = "${file}",
                cwd = "${workspaceFolder}",
                sourceMaps = true,
                skipFiles = { "<node_internals>/**" },
                resolveSourceMapLocations = {
                    "${workspaceFolder}/**",
                    "!**/node_modules/**",
                },
            },
            {
                type = "pwa-node",
                request = "attach",
                name = "Attach to process",
                processId = require("dap.utils").pick_process,
                cwd = "${workspaceFolder}",
                sourceMaps = true,
            },
        }

        -- JavaScript usa as mesmas configs
        dap.configurations.javascript = dap.configurations.typescript


        ui.setup()

        local icons = {
            pause      = "\u{F03E4}", -- nf-md-pause
            play       = "\u{F040A}", -- nf-md-play
            step_into  = "\u{F0E22}", -- nf-md-debug-step-into
            step_over  = "\u{F0E24}", -- nf-md-debug-step-over
            step_out   = "\u{F0E23}", -- nf-md-debug-step-out
            step_back  = "\u{F0E20}", -- nf-md-step-backward
            run_last   = "\u{F0453}", -- nf-md-replay
            terminate  = "\u{F04DB}", -- nf-md-stop
            disconnect = "\u{F0E8E}", -- nf-md-lan-disconnect
            restart    = "\u{F0453}", -- nf-md-restart
        }

        local debug_mappings = {
            { key = "<leader>dc", func = dap.continue,          icon = icons.play,      desc = "Start/Continue" },
            { key = "<leader>d1", func = dap.step_into,         icon = icons.step_into, desc = "Step Into" },
            { key = "<leader>d2", func = dap.step_over,         icon = icons.step_over, desc = "Step Over" },
            { key = "<leader>d3", func = dap.step_out,          icon = icons.step_out,  desc = "Step Out" },
            { key = "<leader>d4", func = dap.step_back,         icon = icons.step_back, desc = "Step Back" },
            { key = "<leader>d5", func = dap.restart,           icon = icons.restart,   desc = "Restart" },
            { key = "<leader>db", func = dap.toggle_breakpoint, icon = "\u{F111}",      desc = "Toggle Breakpoint" },
            { key = "<leader>dq", func = dap.terminate,         icon = icons.terminate, desc = "Terminate" },
        }

        for _, mapping in ipairs(debug_mappings) do
            vim.keymap.set("n", mapping.key, function()
                vim.g.last_debug_command = mapping.func
                mapping.func()
            end, { desc = "Debug: " .. mapping.icon .. " " .. mapping.desc })
        end

        vim.keymap.set("n", "<leader>dB", function()
            vim.g.last_debug_command = function() dap.set_breakpoint() end
            dap.set_breakpoint()
        end, { desc = "Debug: 🔴 Set Breakpoint" })

        vim.keymap.set("n", "<F5>", function()
            if vim.g.last_debug_command then
                vim.g.last_debug_command()
            else
                print("Nenhum comando de depuração anterior encontrado")
            end
        end, { desc = "Debug: Reexecutar último comando" })

        vim.keymap.set("n", "<F7>", ui.toggle, { desc = "Debug: See last session result." })

        -- vim.keymap.set("n", "<leader>dl", function()
        --     require("osv").launch({ port = 8086 })
        -- end, { desc = "Debug: Launch Lua server" })

        dap.listeners.before.attach.dapui_config = function() ui.open() end
        dap.listeners.before.launch.dapui_config = function() ui.open() end
        dap.listeners.before.event_terminated.dapui_config = function() ui.close() end
        dap.listeners.before.event_exited.dapui_config = function() ui.close() end
    end,
}
