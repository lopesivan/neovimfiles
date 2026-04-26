vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    -- group = group,
    pattern  = { "*.bkl" },
    callback = function()
        vim.bo.filetype = "bakefile"
        vim.bo.syntax = "xml"
    end,
})
