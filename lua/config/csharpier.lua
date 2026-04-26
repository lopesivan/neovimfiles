local Path = require("plenary.path")
local Job = require("plenary.job")
local lspconfig_util = require("lspconfig.util")

local cached_configs = {}

local root_finder = lspconfig_util.root_pattern(".git")

local csharpier_finder = function(path)
    if cached_configs[path] ~= nil then
        return cached_configs[path]
    end

    local root = root_finder(path)
    if not root then
        return nil
    end

    local file_path = Path:new(path)
    local root_path = Path:new(root)

    local file_parents = file_path:parents()
    local root_parents = root_path:parents()

    local relative_diff = #file_parents - #root_parents

    for index, dir in ipairs(file_parents) do
        if index > relative_diff then
            break
        end

        local csharpier_path = Path:new({ dir, "csharpierrc.json" })
        if csharpier_path:exists() then
            cached_configs[path] = csharpier_path:absolute()
            return cached_configs[path]
        end

        csharpier_path = Path:new({ dir, ".csharpierrc.json" })
        if csharpier_path:exists() then
            cached_configs[path] = csharpier_path:absolute()
            return cached_configs[path]
        end
    end

    return nil
end

local csharpier = {}

function csharpier.format(bufnr)
    bufnr = bufnr or vim.api.nvim_get_current_buf()

    local filepath = vim.api.nvim_buf_get_name(bufnr)
    if filepath == "" then
        return
    end

    filepath = Path:new(filepath):absolute()

    local csharpier_config = csharpier_finder(filepath)
    if not csharpier_config then
        vim.notify("[csharpier] config não encontrado", vim.log.levels.WARN)
        return
    end

    local input = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    local job = Job:new({
        command = "dotnet-csharpier",
        args = {
            "--write-stdout",
            "--config-path",
            csharpier_config,
            filepath,
        },
        writer = input,
    })

    local output = job:sync()

    if job.code ~= 0 then
        vim.schedule(function()
            vim.notify("[csharpier] falha ao formatar", vim.log.levels.ERROR)
        end)
        return
    end

    vim.schedule(function()
        local view = vim.fn.winsaveview()
        vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, output)
        vim.fn.winrestview(view)
        vim.notify("[csharpier] formatted", vim.log.levels.INFO)
    end)
end

return csharpier
