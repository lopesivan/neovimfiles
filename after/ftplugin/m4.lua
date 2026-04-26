-- ftplugin/m4.lua

--[[
local root_files = { "composer.json" }
local paths = vim.fs.find(root_files, { stop = vim.env.HOME })
-- local root_dir = vim.fs.dirname(paths[1])
local root_dir = function()
    return vim.fn.getcwd()
end

local lsp_server = "/home/ivan/.config/nvim-pde-local/mason/bin/autotools-language-server"
if root_dir then
    vim.lsp.start {
        cmd = { lsp_server },
        root_dir = root_dir,
    }
end

-- local lsp_server = "/home/ivan/.config/nvim-pde-local/mason/bin/autotools-language-server"
local lsp_server =
"/home/ivan/.config/nvim-pde-local/mason/packages/autotools-language-server/venv/bin/autoconf-language-server"

-- Define o root_dir como função mesmo
local root_dir = function()
    return vim.fn.getcwd()
end

-- Verifica se o servidor realmente existe no disco
if vim.fn.executable(lsp_server) == 1 then
    vim.lsp.start {
        name = "autotools_ls", -- um nome único
        cmd = { lsp_server },
        root_dir = root_dir(),
    }
else
    vim.notify("autotools-language-server não encontrado em: " .. lsp_server, vim.log.levels.ERROR)
end

]]
