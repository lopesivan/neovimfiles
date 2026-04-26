local M = {}

local initialized = false

local function get_overseer()
    local ok, overseer = pcall(require, "overseer")
    if not ok then
        vim.notify("overseer.nvim não está disponível", vim.log.levels.WARN)
        return nil
    end
    return overseer
end

local function run_action_for_recent_task(index)
    return function()
        local overseer = get_overseer()
        if not overseer then
            return
        end

        local tasks = overseer.list_tasks({ recent_first = true })
        local task = tasks and tasks[index]

        if not task then
            vim.notify(
                string.format("Não existe task recente #%d", index),
                vim.log.levels.INFO
            )
            return
        end

        overseer.run_action(task)
    end
end

function M.setup()
    local overseer = get_overseer()
    if not overseer then
        return
    end

    overseer.setup({
        strategy = "toggleterm",
        task_list = {
            direction = "bottom",
            min_height = 8,
            max_height = 20,
            default_detail = 1,
        },
    })

    if initialized then
        return
    end
    initialized = true

    -- for i = 1, 4 do
    --     vim.keymap.set("n", "<leader>ttm" .. i, run_action_for_recent_task(i), {
    --         desc = string.format("Run an action on recent task #%d", i),
    --         silent = true,
    --     })
    -- end
    --
    vim.keymap.set("n", "<leader>ttm", function()
        local overseer = require("overseer")
        local tasks = overseer.list_tasks({ recent_first = true })

        if not tasks or vim.tbl_isempty(tasks) then
            vim.notify("Nenhuma task encontrada", vim.log.levels.INFO)
            return
        end

        local items = {}
        for i, task in ipairs(tasks) do
            table.insert(items, string.format("%d: %s", i, task.name or "task"))
        end

        vim.ui.select(items, {
            prompt = "Escolha a task:",
        }, function(choice, idx)
            if idx then
                overseer.run_action(tasks[idx])
            end
        end)
    end, { desc = "Select recent task" })

    vim.api.nvim_create_user_command("OverseerRestartLast", function()
        local overseer = get_overseer()
        if not overseer then
            return
        end

        local ok, task_list = pcall(require, "overseer.task_list")
        if not ok then
            vim.notify("overseer.task_list não está disponível", vim.log.levels.WARN)
            return
        end

        local tasks = overseer.list_tasks({
            status = {
                overseer.STATUS.SUCCESS,
                overseer.STATUS.FAILURE,
                overseer.STATUS.CANCELED,
            },
            sort = task_list.sort_finished_recently,
        })

        if not tasks or vim.tbl_isempty(tasks) then
            vim.notify("No tasks found", vim.log.levels.WARN)
            return
        end

        local most_recent = tasks[1]
        overseer.run_action(most_recent, "restart")
    end, {
        desc = "Restart most recently finished Overseer task",
    })

    vim.api.nvim_create_user_command("Grep", function(params)
        local args = vim.trim(params.args or "")
        if args == "" then
            vim.notify("Grep: forneça um padrão de busca", vim.log.levels.WARN)
            return
        end

        local grepprg = vim.o.grepprg
        if grepprg == "" then
            vim.notify("Grep: grepprg está vazio", vim.log.levels.ERROR)
            return
        end

        local cmd, num_subs = grepprg:gsub("%$%*", args)
        if num_subs == 0 then
            cmd = cmd .. " " .. args
        end

        cmd = vim.fn.expandcmd(cmd)

        local ok, task = pcall(overseer.new_task, {
            cmd = cmd,
            components = {
                {
                    "on_output_quickfix",
                    errorformat = vim.o.grepformat,
                    open = not params.bang,
                    open_height = 8,
                    items_only = true,
                },
                { "on_complete_dispose", timeout = 30 },
                "default",
            },
        })

        if not ok or not task then
            vim.notify("Grep: não foi possível criar task do Overseer", vim.log.levels.ERROR)
            return
        end

        task:start()
    end, {
        nargs = "*",
        bang = true,
        complete = "file",
    })
end

return M
