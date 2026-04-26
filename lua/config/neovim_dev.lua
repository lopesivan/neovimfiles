-- neovim_dev.lua

local JobRunner = require("config.job_runner")

local M = {}

M.sh = function(args)
    JobRunner:new("bash", args):start()
end

M.make = function(args)
    JobRunner:new("make", args):start()
end

M.run = function(command, args)
    local parsed = require("config.dotenv").parse_plugin_env()
    if not parsed.ANTHROPIC_TOKEN then
        print("nao tem")
    else
        print("temmmm")
    end

    JobRunner:new("./" .. command, args):start()
end

M.app = function(command, args)
    local parsed = require("config.dotenv").parse_plugin_env()

    -- se a variável APP_ARGS  for definida em .env seu valor será argumento
    -- do comando.
    -- APP_ARGS= arg1 arg2
    if not parsed.APP_ARGS then
        print("APP_ARGS não foi definido em .env")
    else
        args = { parsed.APP_ARGS }
    end

    -- dotnet new console -o myapp
    -- dotnet  build
    -- ls bin/Debug/net8.0/
    -- cs.lua -> ./dotnet.lua
    if command == "dotnet_run_debug" then
        local cwd          = vim.fn.getcwd()
        local project_name = vim.fn.fnamemodify(cwd, ":t") -- pega o nome da pasta atual
        local binary_path  = string.format("bin/Debug/net8.0/%s", project_name)
        command            = binary_path
        args               = {}
    end

    JobRunner:new(command, args):start()
end

M.applog = function(command, args, logfile)
    JobRunner:new(command, args, logfile):start()
end

return M
