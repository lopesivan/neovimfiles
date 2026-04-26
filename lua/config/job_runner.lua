-- job_runner.lua
local Job = require "plenary.job"
local float_win = require "plenary.window.float"

local JobRunner = {}
JobRunner.__index = JobRunner

function JobRunner:new(cmd, args, logfile)
    local obj = setmetatable({}, self)
    obj.command = cmd
    obj.args = args or {}
    -- obj.logfile = logfile or nil
    obj.logfile = logfile -- corrigido
    obj.output = {}
    obj.count = 0
    obj.float = float_win.percentage_range_window(0.9, 0.8)
    obj:_map_closing_keys()
    return obj
end

function JobRunner:_map_closing_keys()
    local closing_keys = { "q", "<Esc>", "<CR>" }
    local opts = { noremap = true, silent = true }
    for _, key in ipairs(closing_keys) do
        vim.api.nvim_buf_set_keymap(self.float.bufnr, "n", key, "<CMD>close!<CR>", opts)
    end
end

function JobRunner:_finalize_buffer()
    vim.bo[self.float.bufnr].readonly = true
    vim.bo[self.float.bufnr].buftype = "nofile"
    vim.bo[self.float.bufnr].modified = false
    vim.bo[self.float.bufnr].modifiable = false
    vim.opt_local.wrap = false
end

function JobRunner:_save_output()
    if not self.logfile then return end
    local file = io.open(self.logfile, "w")
    if not file then
        print("Erro ao abrir arquivo de log: " .. self.logfile)
        return
    end
    for _, line in ipairs(self.output) do
        file:write(line .. "\n")
    end
    file:close()
    print("Saída salva em: " .. self.logfile)
end

function JobRunner:start()
    Job:new({
        command = self.command,
        args = self.args,
        on_stdout = vim.schedule_wrap(function(_, data)
            if data and data ~= "" then
                vim.api.nvim_buf_set_lines(self.float.bufnr, self.count, self.count + 1, false, { data })
                self.count = self.count + 1
                table.insert(self.output, data)
                print(data)
            end
        end),
        on_stderr = vim.schedule_wrap(function(_, data)
            if data and data ~= "" then
                table.insert(self.output, "stderr: " .. data)
                print("stderr: " .. data)
            end
        end),
        on_exit = vim.schedule_wrap(function(job, code)
            if code ~= 0 then
                local result = vim.deepcopy(job:result())
                vim.list_extend(result, job:stderr_result())
                vim.fn.setqflist({}, "a", {
                    title = "Job Errors",
                    items = vim.tbl_map(function(line)
                        return { text = line }
                    end, result)
                })
            end
            self:_save_output()
            self:_finalize_buffer()
        end),
    }):start()
end

return JobRunner
