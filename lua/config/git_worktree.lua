-- git-worktree.lua

-- lua/my/git_worktrees.lua
local pickers      = require("telescope.pickers")
local finders      = require("telescope.finders")
local conf         = require("telescope.config").values
local actions      = require("telescope.actions")
local action_state = require("telescope.actions.state")
local themes       = require("telescope.themes")

-- Lê e parseia `git worktree list --porcelain`
local function get_worktrees()
    -- você pode trocar por vim.system em NVIM 0.10+
    local lines = vim.fn.systemlist({ "git", "worktree", "list", "--porcelain" })
    if vim.v.shell_error ~= 0 then
        return nil, "Não parece ser um repositório git (ou git não disponível)."
    end

    local result, current = {}, {}
    local function push_current()
        if current.worktree then
            table.insert(result, current)
        end
        current = {}
    end

    for _, line in ipairs(lines) do
        if line == "" then
            push_current()
        else
            local key, val = line:match("^(%S+)%s+(.+)$")
            if key == "worktree" then
                current.worktree = val
            elseif key == "HEAD" then
                current.head = val
            elseif key == "branch" then
                current.branch = val:gsub("^refs/heads/", "")
            elseif key == "bare" then
                current.bare = true
            elseif key == "detached" then
                current.detached = true
            end
        end
    end
    push_current()

    if #result == 0 then
        return nil, "Nenhuma worktree encontrada."
    end
    return result
end

-- Ação ao selecionar: muda :tcd e abre find_files no cwd da worktree
local function open_worktree(wt)
    local path = wt.worktree
    vim.cmd("tcd " .. vim.fn.fnameescape(path))
    --vim.cmd("edit " .. vim.fn.fnameescape(path))
    print(("🌿 worktree: %s  (%s @ %s)"):format(
        path,
        wt.branch or "detached",
        wt.head and wt.head:sub(1, 7) or "???????"
    ))
    -- Abra o que preferir aqui:
    require("telescope.builtin").git_files({ cwd = path, hidden = true })
end

-- Cria o picker
local M = {}

function M.pick_worktree(opts)
    opts = opts or themes.get_dropdown({
        previewer = false,
        prompt_title = "Git Worktrees",
    })

    local wts, err = get_worktrees()
    if not wts then
        vim.notify(err, vim.log.levels.WARN)
        return
    end

    local entries = {}
    for _, wt in ipairs(wts) do
        local branch = wt.branch or (wt.detached and "(detached)" or "(no-branch)")
        local head   = wt.head and wt.head:sub(1, 7) or "???????"
        local disp   = string.format("%-18s  %-8s  %s", branch, head, wt.worktree)
        table.insert(entries, {
            value = wt,
            ordinal = table.concat({ branch, head, wt.worktree }, " "),
            display = disp,
        })
    end

    pickers.new(opts, {
        finder = finders.new_table({
            results = entries,
            entry_maker = function(e) return e end,
        }),
        sorter = conf.generic_sorter(opts),
        attach_mappings = function(prompt_bufnr, _)
            -- Enter: abrir worktree
            actions.select_default:replace(function()
                local selection = action_state.get_selected_entry()
                actions.close(prompt_bufnr)
                open_worktree(selection.value)
            end)

            -- <C-r>: revelar no :Ex (netrw) ou trocar por o que você usa (neo-tree/oil)
            vim.keymap.set("i", "<C-r>", function()
                local sel = action_state.get_selected_entry()
                require("telescope.actions").close(prompt_bufnr)
                vim.cmd("tcd " .. vim.fn.fnameescape(sel.value.worktree))
                vim.cmd("Ex") -- troque por Neo-tree/ou Oil se quiser
            end, { buffer = prompt_bufnr })

            return true
        end,
    }):find()
end

return M
