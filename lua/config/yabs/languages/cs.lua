return {
    tasks = {
        dotnet_build = {
            command = "dotnet build",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },

        dotnet_run = {
            command = "dotnet run",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },

        mono_mcs = {
            command = "mcs %",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },

        mono_csc = {
            command = "csc %",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },

        mono_run = {
            command = "mono " .. vim.fn.expand("%:p:r") .. ".exe",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },

        remove = {
            command = "rm " .. vim.fn.expand("%:p:r") .. ".exe",
            output = "quickfix",
            opts = { open_on_run = "always" },
        },
    },
}
