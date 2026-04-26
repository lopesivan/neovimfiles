local template = {}

local function notify(msg, level)
    vim.notify(msg, level or vim.log.levels.INFO)
end

local function file_exists(path)
    return vim.loop.fs_stat(path) ~= nil
end

local function has_projections()
    return next(vim.b.projectionist or {}) ~= nil
end

local function projectionist_query(key)
    local ok, result = pcall(vim.fn["projectionist#query_exec"], key)
    if not ok or not result or not result[1] then
        return nil
    end
    return result[1]
end

local function projectionist_value(key)
    local query = projectionist_query(key)
    return query and query[2] or nil
end

local function expand_ultisnips_skeleton(snips_name)
    local skeleton = projectionist_value(snips_name)
    if not skeleton then
        return false
    end

    vim.api.nvim_feedkeys("i_" .. skeleton, "n", true)

    local ctrl_r = vim.api.nvim_replace_termcodes("<C-r>", true, false, true)
    local enter = vim.api.nvim_replace_termcodes("<CR>", true, false, true)

    vim.api.nvim_feedkeys(
        ctrl_r .. "=UltiSnips#ExpandSnippet()" .. enter,
        "n",
        true
    )

    return true
end

local function apply_template_replacements()
    local replacements = {
        [[silent! %s/|name%|/\=substitute(expand('%'),'.*\/', '', '')/g]],
        [[silent! %s/|n%|/\=substitute(substitute(expand('%:r'),'.*\/', '', ''),'\<.','\u&','')/g]],
        [[silent! %s/|date%|/\=strftime('%c')/g]],
        [[silent! %s/|user.name|/\=substitute(system('git config user.name'), '\n$', '', '')/g]],
        [[silent! %s/|user.email|/\=substitute(substitute(substitute(system('git config user.email'), '\n$', '', ''), '\s(at)\s','@',''), '\s(dot)\s', '.', 'g')/g]],
        [[silent! %s/|user.site|/\=substitute(system('git config user.site'), '\n$', '', '')/g]],
    }

    for _, cmd in ipairs(replacements) do
        vim.cmd(cmd)
    end
end

local function load_template_file(home, filetype, extension)
    local fname = string.format("%s/templates/%s/skel.%s", home, filetype, extension)

    if not file_exists(fname) then
        notify("Não encontrei o template: " .. fname, vim.log.levels.WARN)
        return false
    end

    vim.cmd(("e! | r %s | 1d"):format(vim.fn.fnameescape(fname)))
    apply_template_replacements()
    return true
end

template.load = function()
    local filetype = vim.bo.filetype
    local extension = vim.fn.expand("%:e")
    local home = vim.env.NDE_APP_CONFIG

    if filetype == "" then
        filetype = vim.fn.expand("%")
    end

    if not has_projections() then
        notify("arquivo `.projections.json' não existe.", vim.log.levels.INFO)
        load_template_file(home, filetype, extension)
        return
    end

    local skeleton = projectionist_value("skeleton")
    if not skeleton then
        notify("skeleton não definido no arquivo `.projections.json'.", vim.log.levels.INFO)
        load_template_file(home, filetype, extension)
        return
    end

    notify("skeleton: " .. skeleton, vim.log.levels.INFO)
    expand_ultisnips_skeleton("skeleton")
end

template.yaml = function()
    local source_buf = vim.api.nvim_get_current_buf()
    local filetype = vim.bo[source_buf].filetype
    local home = vim.env.NDE_APP_CONFIG

    if not home or home == "" then
        notify("NDE_APP_CONFIG não está definido.", vim.log.levels.ERROR)
        return
    end

    if filetype == "" then
        notify("Filetype não detectado.", vim.log.levels.WARN)
        return
    end

    local output_name = "cheetah.yml"
    local output_path = vim.fn.getcwd() .. "/" .. output_name
    local fname = string.format("%s/templates/%s/cheetah.yml", home, filetype)

    --------------------------------------------------
    -- 🔎 encontrar buffer existente
    --------------------------------------------------
    local buf = nil
    for _, b in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_get_name(b):match(output_name .. "$") then
            buf = b
            break
        end
    end

    --------------------------------------------------
    -- 🔎 encontrar janela que já usa esse buffer
    --------------------------------------------------
    local win = nil
    if buf then
        for _, w in ipairs(vim.api.nvim_list_wins()) do
            if vim.api.nvim_win_get_buf(w) == buf then
                win = w
                break
            end
        end
    end

    --------------------------------------------------
    -- 📦 lógica de criação/uso
    --------------------------------------------------
    if win then
        -- já está visível → usar janela existente
        vim.api.nvim_set_current_win(win)
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, {})
    else
        -- precisa abrir janela
        vim.cmd.new()

        if not buf then
            buf = vim.api.nvim_create_buf(true, false)
            vim.api.nvim_buf_set_name(buf, output_name)
        end

        vim.api.nvim_win_set_buf(0, buf)
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, {})
    end

    vim.bo[buf].filetype = "yaml"

    --------------------------------------------------
    -- 📄 carregar template
    --------------------------------------------------
    if file_exists(fname) then
        vim.cmd("0r " .. vim.fn.fnameescape(fname))
        vim.cmd("1d")
    else
        notify("Não encontrei o template: " .. fname, vim.log.levels.WARN)
    end

    --------------------------------------------------
    -- 💾 salvar
    --------------------------------------------------
    local existed = vim.fn.filereadable(output_path) == 1
    local ok, err = pcall(vim.cmd, existed and "write!" or "write")

    if not ok then
        notify("Erro ao salvar: " .. tostring(err), vim.log.levels.ERROR)
        return
    end

    if existed then
        notify("Arquivo sobrescrito: " .. output_name, vim.log.levels.WARN)
    else
        notify("Arquivo criado: " .. output_name, vim.log.levels.INFO)
    end
end

return template
