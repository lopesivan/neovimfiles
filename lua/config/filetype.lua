-- programa em lua

vim.filetype.add({
    extension = {
        puml = "plantuml",
    },
})

vim.filetype.add({
    extension = {
        gd = "gdscript",
    },
})

vim.filetype.add({
    extension = {
        yabs = "yabs",
    },
})

vim.filetype.add({
    extension = {
        plt = "gnuplot",
    },
})

vim.filetype.add({
    extension = {
        foo = "fooscript",
    },
    filename = {
        ["Foofile"] = "fooscript",
    },
    pattern = {
        ["~/%.config/foo/.*"] = "fooscript",
    },
    filename = {
        ["configure.ac"] = "m4",
    },
})

vim.filetype.add({
    extension = {
        h = function(path, bufnr)
            if vim.fn.search("\\C^#include <[^>.]\\+>$", "nw") ~= 0 then
                return "cpp"
            end
            return "c"
        end,
    },
})

vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
        vim.cmd.set("filetype=term")
    end,
})

vim.filetype.add({
    extension = {
        -- fnl = "fennel",
        wiki = "markdown",
    },
    filename = {
        ["go.sum"] = "gosum",
        ["go.mod"] = "gomod",
    },
})

vim.filetype.add({
    -- Detect and assign filetype based on the extension of the filename
    extension = {
        mdx = "mdx",
        log = "log",
        conf = "conf",
        env = "dotenv",
    },
    -- Detect and apply filetypes based on the entire filename
    filename = {
        [".vars"] = "dotvars",
        [".env"] = "dotenv",
        ["env"] = "dotenv",
        ["tsconfig.json"] = "json",
    },
    -- Detect and apply filetypes based on certain patterns of the filenames
    pattern = {
        -- INFO: Match filenames like - ".env.example", ".env.local" and so on
        ["%.env%.[%w_.-]+"] = "dotenv",
        ["%.vars%.[%w_.-]+"] = "dotvars",
    },
})
