local M = {}

local defaults = {
    curl_cmd = { "curl", "-fsSL" },
    list_url = "https://cht.sh/:list",
    query_url = "https://cht.sh/%s?T",
    win = {
        split = "belowright vsplit",
        width = 90,
    },
    ui = {
        select_prompt = "Select a cheatsheet:",
        notify = true,
    },
    buffer = {
        filetype = "markdown",
        bufhidden = "wipe",
        modifiable = false,
        keymaps = true,
    },
    cache = {
        enabled = true,
        ttl_ms = 5 * 60 * 1000,
    },
    keymaps = {
        close = { "q", "<Esc>" },
        reload = "r",
        open_input = "o",
    },
}

M.opts = vim.deepcopy(defaults)

local state = {
    list_cache = nil,
    list_cache_time = 0,
}

local function now_ms()
    return vim.loop.hrtime() / 1e6
end

local function notify(msg, level)
    if M.opts.ui.notify then
        vim.notify(msg, level or vim.log.levels.INFO)
    end
end

local function tbl_extend(...)
    return vim.tbl_deep_extend("force", ...)
end

local function system_text(cmd, callback)
    vim.system(cmd, { text = true }, function(result)
        vim.schedule(function()
            callback(result)
        end)
    end)
end

local function build_url(query)
    return M.opts.query_url:format(query)
end

local function encode_query(query)
    query = vim.trim(query or "")
    query = query:gsub("%s+", "+")
    return query
end

local function split_lines(text)
    return vim.split(text or "", "\n", { trimempty = false })
end

local function is_cache_valid()
    if not M.opts.cache.enabled then
        return false
    end
    if not state.list_cache then
        return false
    end
    return (now_ms() - state.list_cache_time) <= M.opts.cache.ttl_ms
end

local function create_scratch_buf(name, lines)
    local buf = vim.api.nvim_create_buf(false, true)

    if name and name ~= "" then
        pcall(vim.api.nvim_buf_set_name, buf, name)
    end

    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = M.opts.buffer.bufhidden
    vim.bo[buf].swapfile = false
    vim.bo[buf].modifiable = true
    vim.bo[buf].filetype = M.opts.buffer.filetype

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines or {})

    if not M.opts.buffer.modifiable then
        vim.bo[buf].modifiable = false
    end

    return buf
end

local function close_buf(buf)
    if buf and vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
    end
end

local function open_window_with_buf(buf)
    vim.cmd(M.opts.win.split)
    local win = vim.api.nvim_get_current_win()
    vim.api.nvim_win_set_buf(win, buf)

    if M.opts.win.width and vim.api.nvim_win_is_valid(win) then
        pcall(vim.api.nvim_win_set_width, win, M.opts.win.width)
    end

    vim.api.nvim_win_set_cursor(win, { 1, 0 })
    return win
end

local function prompt_query(callback)
    vim.ui.input({ prompt = "cht.sh > " }, function(input)
        local query = vim.trim(input or "")
        if query ~= "" then
            callback(query)
        end
    end)
end

local function fetch_list(callback)
    if is_cache_valid() then
        callback(state.list_cache)
        return
    end

    local cmd = vim.list_extend(vim.deepcopy(M.opts.curl_cmd), { M.opts.list_url })

    system_text(cmd, function(result)
        if result.code ~= 0 then
            notify(
                "Erro ao listar cheatsheets: "
                .. ((result.stderr and result.stderr ~= "") and result.stderr or "falha desconhecida"),
                vim.log.levels.ERROR
            )
            callback(nil)
            return
        end

        local items = vim.split(result.stdout or "", "\n", { trimempty = true })

        if #items == 0 then
            notify("cht.sh retornou lista vazia", vim.log.levels.WARN)
            callback(nil)
            return
        end

        state.list_cache = items
        state.list_cache_time = now_ms()
        callback(items)
    end)
end

local function render_cheatsheet(query, content)
    local lines = split_lines(content)
    local name = ("cht://%s"):format(query)
    local buf = create_scratch_buf(name, lines)
    local win = open_window_with_buf(buf)

    if M.opts.buffer.keymaps then
        for _, lhs in ipairs(M.opts.keymaps.close) do
            vim.keymap.set("n", lhs, function()
                close_buf(buf)
            end, { buffer = buf, silent = true, nowait = true, desc = "Close cht buffer" })
        end

        vim.keymap.set("n", M.opts.keymaps.reload, function()
            M.run(query, { force = true })
            if vim.api.nvim_win_is_valid(win) then
                close_buf(buf)
            end
        end, { buffer = buf, silent = true, nowait = true, desc = "Reload cheatsheet" })

        vim.keymap.set("n", M.opts.keymaps.open_input, function()
            prompt_query(function(new_query)
                M.run(new_query)
            end)
        end, { buffer = buf, silent = true, nowait = true, desc = "Open cht input" })
    end
end

function M.run(query, opts)
    opts = opts or {}
    query = vim.trim(query or "")

    if query == "" then
        fetch_list(function(items)
            if not items then
                return
            end

            vim.ui.select(items, { prompt = M.opts.ui.select_prompt }, function(choice)
                if choice then
                    M.run(choice)
                end
            end)
        end)
        return
    end

    local encoded = encode_query(query)
    local url = build_url(encoded)
    local cmd = vim.list_extend(vim.deepcopy(M.opts.curl_cmd), { url })

    system_text(cmd, function(result)
        if result.code ~= 0 then
            notify(
                "Erro ao consultar cht.sh: "
                .. ((result.stderr and result.stderr ~= "") and result.stderr or "falha desconhecida"),
                vim.log.levels.ERROR
            )
            return
        end

        local stdout = result.stdout or ""
        if stdout == "" then
            notify("cht.sh retornou vazio para: " .. query, vim.log.levels.WARN)
            return
        end

        render_cheatsheet(query, stdout)
    end)
end

function M.complete(arglead, _, _)
    if not is_cache_valid() then
        return {}
    end

    local out = {}
    local needle = vim.pesc(arglead or "")

    for _, item in ipairs(state.list_cache or {}) do
        if item:match("^" .. needle) or item:match(needle) then
            table.insert(out, item)
        end
    end

    return out
end

function M.refresh_list()
    state.list_cache = nil
    state.list_cache_time = 0
    fetch_list(function(_) end)
end

function M.setup(opts)
    M.opts = tbl_extend(defaults, opts or {})

    vim.api.nvim_create_user_command("Cht", function(args)
        M.run(args.args)
    end, {
        nargs = "*",
        desc = "Query cht.sh",
        complete = function(arglead, cmdline, cursorpos)
            return M.complete(arglead, cmdline, cursorpos)
        end,
    })

    if M.opts.command ~= false and M.opts.command == "preload_list" then
        M.refresh_list()
    end
end

return M
