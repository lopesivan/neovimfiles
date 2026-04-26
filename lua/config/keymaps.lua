local function c(command)
    return string.format("<CMD>%s<CR>", command)
end

local function fileExist(path)
    local fs_stat = vim.loop.fs_stat(path)
    return fs_stat ~= nil
end

-- c1 e c2
-- local cmd = vim.cmd

local builtin = require "telescope.builtin"

-- alt + /
vim.keymap.set("n", "<m-/>", builtin.current_buffer_fuzzy_find)


-- Mapeia a tecla ASCII 31 para fechar o Neovim: <c-/>
vim.keymap.set("n", "<C-_>", ":q!<CR>", { noremap = true, silent = true })


-- vim.keymap.set("n", "<leader>c1", [[:%g/^\n\{2,\}/ d<CR>:%s/\s\+$//g<CR>]], { silent = true })
-- vim.keymap.set("n", "<leader>c2", [[:setlocal expandtab<CR>:retab<CR>]], { silent = true })

local function skel()
    local key = "skeleton"
    local query_result = key

    local path = "./.projections.json"
    if fileExist(path) then
        if not vim.tbl_isempty(vim.b.projectionist) then
            key = "skeleton"
            query_result = vim.fn["projectionist#query_exec"](key)[1][2]
        end
    end

    vim.api.nvim_feedkeys("i_" .. query_result, "n", true)
    local ctrlR = vim.api.nvim_replace_termcodes("<C-r>", true, false, true)
    local enter = vim.api.nvim_replace_termcodes("<C-m>", true, false, true)
    vim.api.nvim_feedkeys(
        ctrlR .. "=UltiSnips#ExpandSnippet()" .. enter,
        "n",
        true
    )
end

-- vim.keymap.set("n", "<leader>kk", function()
--     skel()
-- end, { expr = true, desc = "Load Skeleton" })

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true })

-- Better viewing
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("n", "g,", "g,zvzz")
vim.keymap.set("n", "g;", "g;zvzz")

-- Scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Paste
vim.keymap.set("n", "]p", "o<Esc>p", { desc = "Paste below" })
vim.keymap.set("n", "]P", "O<Esc>p", { desc = "Paste above" })

-- Better escape using jk in insert and terminal mode
-- vim.keymap.set("i", "jk", "<ESC>")
-- vim.keymap.set("t", "jk", "<C-\\><C-n>")
-- vim.keymap.set("t", "<C-h>", "<C-\\><C-n><C-w>h")
-- vim.keymap.set("t", "<C-j>", "<C-\\><C-n><C-w>j")
-- vim.keymap.set("t", "<C-k>", "<C-\\><C-n><C-w>k")
-- vim.keymap.set("t", "<C-l>", "<C-\\><C-n><C-w>l")

-- Add undo break-points
-- vim.keymap.set("i", ",", ",<c-g>u")
-- vim.keymap.set("i", ".", ".<c-g>u")
-- vim.keymap.set("i", ";", ";<c-g>u")

-- Better indent
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Paste over currently selected text without yanking it
--vim.keymap.set("v", "p", '"_dp')

-- Insert blank line
-- vim.keymap.set("n", "]<Space>", "o<Esc>")
-- vim.keymap.set("n", "[<Space>", "O<Esc>")

-- My maps
-- vim.keymap.set("n", "?", ":let g:session_autosave='no'<CR>:q!<CR>")
vim.keymap.set("n", "\\\\", ":w!<CR>")

-- Auto indent
vim.keymap.set("n", "i", function()
    if #vim.fn.getline "." == 0 then
        return [["_cc]]
    else
        return "i"
    end
end, { expr = true })

-- command: AsyncTaskList
vim.g.asyncrun_open = 6
