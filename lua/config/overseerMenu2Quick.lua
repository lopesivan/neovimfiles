local M = {}

local last_edit_win = nil

local function remember_window()
    local win = vim.api.nvim_get_current_win()
    if vim.api.nvim_win_is_valid(win) then
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].buftype == "" then
            last_edit_win = win
        end
    end
end

local function restore_window()
    if last_edit_win and vim.api.nvim_win_is_valid(last_edit_win) then
        vim.api.nvim_set_current_win(last_edit_win)
    end
end

local function run_in_editor_context(cmd)
    return function()
        restore_window()
        vim.cmd(cmd)
    end
end

function M.setup()
    vim.api.nvim_create_autocmd({ "BufEnter", "WinEnter" }, {
        callback = function()
            remember_window()
        end,
    })

    vim.api.nvim_create_user_command("OverseerMenuBuild", function()
        run_in_editor_context("OverseerBuild")()
    end, {})

    vim.api.nvim_create_user_command("OverseerMenuRun", function()
        run_in_editor_context("OverseerRun")()
    end, {})

    vim.api.nvim_create_user_command("OverseerMenuOpen", function()
        vim.cmd("OverseerOpen")
    end, {})

    vim.cmd([[
nmenu Overseer.Build   :OverseerMenuBuild<CR>
nmenu Overseer.Run     :OverseerMenuRun<CR>
nmenu Overseer.Open    :OverseerMenuOpen<CR>
]])

    vim.keymap.set("n", "<F12>", "<Cmd>call Menu2Quick('Overseer', 'n')<CR>", {
        noremap = true,
        silent = true,
    })
end

return M
