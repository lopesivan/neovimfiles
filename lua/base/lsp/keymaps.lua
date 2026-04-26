local M = {}

function M.on_attach(client, buffer)
    local self = M.new(client, buffer)

    local format = require("base.lsp.format").format
    local telescope_builtin = require "telescope.builtin"
    local lsp_utils = require "base.lsp.utils"

    -- Definir todos os mapeamentos em uma tabela
    local mappings = {
        { "<leader>li", vim.cmd.LspInfo,                   { desc = "vim.cmd.LspInfo" } },
        { "<leader>l0", vim.cmd.LspStop,                   { desc = "vim.cmd.LspStop" } },
        { "<leader>l1", vim.cmd.LspRestart,                { desc = "vim.cmd.LspRestart" } },

        { "gd",         telescope_builtin.lsp_definitions, { desc = "Goto Definition" } },
        { "gD",         vim.lsp.buf.declaration,           { desc = "Goto Declaração" } },
        {
            "gI",
            telescope_builtin.lsp_implementations,
            { desc = "Goto Implementation" },
            { "gr",                        telescope_builtin.lsp_references, { desc = "References" } },
        },
        {
            "gT",
            telescope_builtin.lsp_type_definitions,
            { desc = "Goto Type Definition" },
        },
        { "K",  vim.lsp.buf.hover,                   { desc = "Hover" } },
        {
            "gK",
            vim.lsp.buf.signature_help,
            { desc = "Signature Help", has = "signatureHelp" },
        },
        { "]d", M.diagnostic_goto(true),             { desc = "Next Diagnostic" } },
        { "[d", M.diagnostic_goto(false),            { desc = "Prev Diagnostic" } },
        { "]e", M.diagnostic_goto(true, "ERROR"),    { desc = "Next Error" } },
        { "[e", M.diagnostic_goto(false, "ERROR"),   { desc = "Prev Error" } },
        { "]w", M.diagnostic_goto(true, "WARNING"),  { desc = "Next Warning" } },
        { "[w", M.diagnostic_goto(false, "WARNING"), { desc = "Prev Warning" } },
        {
            "<leader>la",
            vim.lsp.buf.code_action,
            { desc = "Code Action", mode = { "n", "v" }, has = "codeAction" },
        },
        {
            "<leader>lf",
            format,
            { desc = "Format Document", has = "documentFormatting" },
        },
        {
            "<leader>lf",
            format,
            { desc = "Format Range", mode = "v", has = "documentRangeFormatting" },
        },
        {
            "<leader>rn",
            vim.lsp.buf.rename,
            { expr = true, desc = "Rename", has = "rename" },
        },
        {
            "<leader>ll",
            vim.lsp.codelens.run,
            { expr = true, desc = "CodeLens Action" },
        },
        { "<leader>lq", vim.diagnostic.setloclist, { desc = "Quickfix" } },
        { "<leader>lr", vim.lsp.buf.rename,        { desc = "rename" } },
        {
            "<leader>ls",
            telescope_builtin.lsp_document_symbols,
            { desc = "Document Symbols" },
        },
        {
            "<leader>lS",
            telescope_builtin.lsp_dynamic_workspace_symbols,
            { desc = "Workspace Symbols" },
        },
        {
            "<leader>lw",
            lsp_utils.toggle_diagnostics,
            { desc = "Toggle Inline Diagnostics" },
        },
    }

    -- Loop pelos mapeamentos e configure-os
    for _, map in pairs(mappings) do
        self:map(map[1], map[2], map[3])
    end
end

function M.new(client, buffer)
    return setmetatable({ client = client, buffer = buffer }, { __index = M })
end

function M:has(cap)
    return self.client.server_capabilities[cap .. "Provider"]
end

function M:map(lhs, rhs, opts)
    opts = opts or {}
    if opts.has and not self:has(opts.has) then
        return
    end
    vim.keymap.set(
        opts.mode or "n",
        lhs,
        type(rhs) == "string" and ("<cmd>%s<cr>"):format(rhs) or rhs,
        ---@diagnostic disable-next-line: no-unknown
        {
            silent = true,
            buffer = self.buffer,
            expr = opts.expr,
            desc = opts.desc,
        }
    )
end

function M.diagnostic_goto(next, severity)
    local go = next and vim.diagnostic.goto_next or vim.diagnostic.goto_prev
    severity = severity and vim.diagnostic.severity[severity] or nil
    return function()
        go { severity = severity }
    end
end

return M
