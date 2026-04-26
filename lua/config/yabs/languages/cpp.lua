return {
    tasks = {
        run = {
            command = function()
                require("yabs").languages.c:run_task("run")
            end,
            desc = "./" .. vim.fn.expand("%<"),
            type = "lua",
        },

        build = {
            command = function()
                require("yabs").languages.c:run_task("build")
            end,
            desc = ("g++ -c %s && ./%s"):format(vim.fn.expand("%"), vim.fn.expand("%<")),
            type = "lua",
        },
    },
}
