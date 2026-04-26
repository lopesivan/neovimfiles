-- uerj.lua
-- uerj.lua - uerj
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-pde/ftdetect

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
    -- group = group,
    pattern  = { "*.uerj" },
    callback = function()
        vim.bo.filetype = "uerj"
    end,
})
-- vim: fdm=marker:sw=4:sts=4:et
