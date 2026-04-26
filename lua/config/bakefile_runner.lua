local M = {}

local defaults = {
    wx_install_dir = os.getenv("HOME") .. "/.local/wxwidgets/linux-wx-3.2.4",
    wx_source_dir = os.getenv("HOME") .. "/.local/wxwidgets/wxWidgets-3.2.4-linux",
    python_version = "2.7.18",
    default_output_format = "gnu",
    notify = true,
}

M.opts = vim.deepcopy(defaults)

local function notify(msg, level)
    if M.opts.notify then
        vim.notify(msg, level or vim.log.levels.INFO)
    end
end

local function get_bakefile_environment()
    return {
        WX_INSTALL_DIR = M.opts.wx_install_dir,
        WX_SOURCE_DIR = M.opts.wx_source_dir,
        WX_ACLOCAL_DIR = M.opts.wx_source_dir .. "/build/aclocal",
        PYTHON_VERSION = M.opts.python_version,
        bakefile_path = M.opts.wx_install_dir .. "/bin/bakefile",
    }
end

local function executable_exists(path)
    return vim.fn.executable(path) == 1
end

local function run_bakefile(bkl_path, output_format)
    local env = get_bakefile_environment()
    local format = output_format or M.opts.default_output_format
    local makefile_name = "Makefile"

    if not executable_exists(env.bakefile_path) then
        notify("Executável bakefile não encontrado: " .. env.bakefile_path, vim.log.levels.ERROR)
        return
    end

    local cmd = table.concat({
        string.format("PYENV_VERSION=%s", vim.fn.shellescape(env.PYTHON_VERSION)),
        string.format("WX_INSTALL_DIR=%s", vim.fn.shellescape(env.WX_INSTALL_DIR)),
        string.format("WX_SOURCE_DIR=%s", vim.fn.shellescape(env.WX_SOURCE_DIR)),
        string.format("WX_ACLOCAL_DIR=%s", vim.fn.shellescape(env.WX_ACLOCAL_DIR)),
        vim.fn.shellescape(env.bakefile_path),
        "-f",
        vim.fn.shellescape(format),
        vim.fn.shellescape(bkl_path),
        "-o",
        vim.fn.shellescape(makefile_name),
    }, " ")

    local output = vim.fn.system(cmd)

    if vim.v.shell_error == 0 then
        notify("✓ Bakefile processado com sucesso!", vim.log.levels.INFO)
        if output ~= nil and output ~= "" then
            vim.schedule(function()
                vim.notify(output, vim.log.levels.INFO)
            end)
        end
    else
        notify("✗ Erro ao processar Bakefile", vim.log.levels.ERROR)
        if output ~= nil and output ~= "" then
            vim.schedule(function()
                vim.notify(output, vim.log.levels.ERROR)
            end)
        end
    end
end

function M.run_current_file(output_format)
    local current_file = vim.fn.expand("%:p")

    if current_file == "" then
        notify("Nenhum arquivo atual.", vim.log.levels.WARN)
        return
    end

    if not current_file:match("%.bkl$") then
        notify("Arquivo não é um Bakefile (.bkl)!", vim.log.levels.WARN)
        return
    end

    run_bakefile(current_file, output_format)
end

function M.run_file(path, output_format)
    if not path or path == "" then
        notify("Uso: :RunBakefile <arquivo.bkl>", vim.log.levels.WARN)
        return
    end

    local absolute_path = vim.fn.fnamemodify(path, ":p")

    if not absolute_path:match("%.bkl$") then
        notify("Arquivo informado não é um Bakefile (.bkl)!", vim.log.levels.WARN)
        return
    end

    if vim.fn.filereadable(absolute_path) ~= 1 then
        notify("Arquivo não encontrado: " .. absolute_path, vim.log.levels.ERROR)
        return
    end

    run_bakefile(absolute_path, output_format)
end

function M.setup(opts)
    M.opts = vim.tbl_deep_extend("force", defaults, opts or {})

    vim.api.nvim_create_user_command("RunBakefile", function(command_opts)
        if command_opts.args ~= "" then
            M.run_file(command_opts.args, M.opts.default_output_format)
        else
            M.run_current_file(M.opts.default_output_format)
        end
    end, {
        nargs = "?",
        desc = "Executa o Bakefile atual ou um arquivo .bkl informado",
    })

    vim.api.nvim_create_user_command("RunBakefileFormat", function(command_opts)
        local format = command_opts.args ~= "" and command_opts.args or M.opts.default_output_format
        M.run_current_file(format)
    end, {
        nargs = "?",
        desc = "Executa o Bakefile atual com formato específico",
    })

end

return M
