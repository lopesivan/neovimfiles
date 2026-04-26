-- cpp.lua - cpp
-- Maintainer: Ivan Lopes
-- ~/.config/nvim/ftdetect

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    -- group = group,
    pattern  = { "*.cpp" },
    callback = function()
        vim.bo.filetype = "cpp"
    end,
})
-- vim: fdm=marker:sw=4:sts=4:et
