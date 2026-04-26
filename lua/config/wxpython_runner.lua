-- wxpython_runner.lua
local M = {}

local defaults = {
    pyenv_version = "NEOVIM",
    python_site_packages = "python3.10/site-packages/wx",
    notify = true,
}

M.opts = vim.deepcopy(defaults)

local function notify(msg, level)
    if M.opts.notify then
        vim.notify(msg, level or vim.log.levels.INFO)
    end
end

local function get_wx_environment()
    local pyenv_root = vim.fn.system("pyenv root"):gsub("\n", "")
    local python_version_path = pyenv_root .. "/versions/" .. M.opts.pyenv_version
    local python_lib_path = python_version_path .. "/lib"
    local wx_packages_path = python_lib_path .. "/" .. M.opts.python_site_packages

    return {
        LD_LIBRARY_PATH = wx_packages_path,
        python_path = python_version_path .. "/bin/python",
        python_version_path = python_version_path,
    }
end

local function run_python_with_wx(script_path)
    local env = get_wx_environment()

    local cmd = string.format(
        "LD_LIBRARY_PATH=%s %s %s",
        env.LD_LIBRARY_PATH,
        env.python_path,
        vim.fn.shellescape(script_path)
    )

    vim.fn.system(cmd)

    if vim.v.shell_error == 0 then
        notify("✓ Script wxPython executado com sucesso!", vim.log.levels.INFO)
    else
        notify("✗ Erro ao executar script wxPython", vim.log.levels.ERROR)
    end
end

function M.run_current_file()
    local current_file = vim.fn.expand("%:p")

    if current_file:match("%.py$") then
        run_python_with_wx(current_file)
    else
        notify("Arquivo não é um script Python!", vim.log.levels.WARN)
    end
end

function M.run_file(path)
    if not path or path == "" then
        notify("Uso: :RunWxPythonFile <caminho>", vim.log.levels.WARN)
        return
    end

    run_python_with_wx(path)
end

function M.setup(opts)
    M.opts = vim.tbl_deep_extend("force", defaults, opts or {})

    vim.api.nvim_create_user_command("RunWxPython", function()
        M.run_current_file()
    end, {
        desc = "Executa o arquivo Python atual com wxPython",
    })

    vim.api.nvim_create_user_command("RunWxPythonFile", function(command_opts)
        M.run_file(command_opts.args)
    end, {
        nargs = 1,
        desc = "Executa um arquivo Python específico com wxPython",
    })
end

return M
