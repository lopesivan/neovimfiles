-- vim-fugitive.lua
return {
    {
        "tpope/vim-fugitive",
        lazy = false,
        dependencies = { "tpope/vim-rhubarb" },
        config = function()
            local Group_Fugitive = vim.api.nvim_create_augroup("Group_Fugitive", {})

            local autocmd = vim.api.nvim_create_autocmd
            autocmd("BufWinEnter", {
                group = Group_Fugitive,
                pattern = "*",
                callback = function()
                    if vim.bo.ft ~= "fugitive" then
                        return
                    end

                    local bufnr = vim.api.nvim_get_current_buf()

                    --  New ---------------------------------------------

                    vim.keymap.set("n", "<leader>nb", function()
                        local branch = vim.fn.input("[Nova branch] > ")
                        if branch == "" then
                            print("❌ Nome da branch não informado. Nenhuma ação foi executada.")
                            return
                        end
                        local cmd = string.format("checkout -b %s", branch)
                        print("🌿 Criando branch:", branch)
                        vim.cmd.Git { cmd }
                    end, {
                        desc = "🌿 Criar nova branch",
                        buffer = bufnr,
                        remap = false,
                    })

                    vim.keymap.set("n", "<leader>nw", function()
                        local path = vim.fn.input("[Path da nova worktree] > ")
                        if path == "" then
                            print("❌ Caminho da worktree não informado.")
                            return
                        end

                        local branch = vim.fn.input("[Branch para a worktree] > ")
                        if branch == "" then
                            print("❌ Nome da branch não informado.")
                            return
                        end

                        local cmd = string.format("worktree add %s %s", path, branch)
                        print("🔧 Criando worktree:", path, "para branch:", branch)
                        vim.cmd.Git { cmd }
                    end, {
                        desc = "🔧 Criar nova worktree",
                        buffer = bufnr,
                        remap = false,
                    })

                    -- PUSH ---------------------------------------------
                    -- git push
                    vim.keymap.set("n", "<leader>p0", function()
                        vim.cmd.Git "push"
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push",
                    })

                    -- git push --all origin
                    vim.keymap.set("n", "<leader>p1", function()
                        local cmd = string.format("push %s %s", "--all", "origin")
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push --all origin",
                    })

                    -- git push -u origin
                    vim.keymap.set("n", "<leader>p2", function()
                        local cmd = string.format("push %s %s", "-u", "origin")
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push -u origin",
                    })

                    -- git push -u origin main
                    vim.keymap.set("n", "<leader>p3", function()
                        local cmd = string.format("push %s %s %s", "-u", "origin", "main")
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push -u origin main",
                    })

                    -- git push --set-upstream origin main
                    --[[
                    vim.keymap.set("n", "<leader>p4", function()
                        local cmd = string.format(
                            "push %s %s %s",
                            "--set-upstream",
                            "origin",
                            "main"
                        )
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push --set-upstream origin main",
                    })
]]

                    -- git push --set-upstream origin main
                    vim.keymap.set("n", "<leader>p4", function()
                        local branch = vim.fn.system "git rev-parse --abbrev-ref HEAD"
                        -- Remove newline do resultado
                        branch = branch:gsub("%s+", "")
                        if branch == "" then
                            print "Não informou o nome da branch. Nenhuma ação foi executada."
                            return
                        end
                        local cmd = string.format(
                            "push %s %s %s",
                            "--set-upstream",
                            "origin",
                            branch
                        )
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "🚀 git push --set-upstream origin main",
                    })

                    -- DOC -------------------------------------------------------------
                    -- imprime correto branch
                    -- lua print ( require( 'lualine.components.branch.git_branch' ).get_branch(vim.api.nvim_get_current_buf()) )

                    --[[
        local branch =
            require("lualine.components.branch.git_branch").get_branch(
                vim.api.nvim_get_current_buf()
            )
        if branch == "" then
            print "Não informou o nome da branch. Nenhuma ação foi executada."
            return
        end
]]
                    -- -----------------------------------------------------------------

                    -- CI - Commit -----------------------------------------------------

                    vim.keymap.set("n", "<leader>ci", function()
                        local message = vim.fn.input "[message] > "
                        if message == "" then
                            print "Mensagem de commit está vazia. Nenhuma ação foi executada."
                            return
                        end
                        local cmd = string.format("commit -m '%s'", message)
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📝 Commit",
                    })

                    -- dry --------------------------------------------------------------
                    -- dry-run= !clean -dfx
                    vim.keymap.set("n", "<leader>dry0", function()
                        require("config.nvim_dev").app(
                            "git",
                            { "clean", "-dfx" }
                        )
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "❌ dry-run",
                    })

                    -- dry= !clean -df
                    vim.keymap.set("n", "<leader>dry1", function()
                        require("config.nvim_dev").app(
                            "git",
                            { "clean", "-df" }
                        )
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "❌ dry",
                    })
                    -- LS --------------------------------------------------------------

                    -- ls-ref= !git for-each-ref --sort=-committerdate refs/heads/
                    vim.keymap.set("n", "<leader>ls0", function()
                        require("config.nvim_dev").app(
                            "git",
                            { "for-each-ref", "--sort=-committerdate", "refs/heads/" }
                        )
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📂 ls-ref",
                    })
                    -- ls-head = !git --no-pager reflog
                    vim.keymap.set("n", "<leader>ls1", function()
                        require("config.nvim_dev").app("git", { "--no-pager", "reflog" })
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📂 ls-head",
                    })
                    -- ls-ignored = !"git ls-files --others --ignored --exclude-standard"
                    vim.keymap.set("n", "<leader>ls2", function()
                        require("config.nvim_dev").app(
                            "git",
                            { "ls-files", "--others", "--ignored", "--exclude-standard" }
                        )
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📂 ls-ignored",
                    })
                    -- ls-untracked = !"git ls-files --others --exclude-standard"
                    vim.keymap.set("n", "<leader>ls3", function()
                        require("config.nvim_dev").app(
                            "git",
                            { "ls-files", "--others", "--exclude-standard" }
                        )
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📂 ls-untracked",
                    })
                    -- ls-deleted-files = "!git ls-files --deleted"
                    vim.keymap.set("n", "<leader>ls4", function()
                        require("config.nvim_dev").app("git", { "ls-files", "--deleted" })
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📂 ls-deleted-files",
                    })

                    --
                    -- remove  ---------------------------------------------------------
                    -- Para remover arquivos que estão na área unstaged (não indexados) no Git, você pode usar o comando abaixo:
                    -- git restore --source=HEAD --staged --worktree .
                    -- Explicação:
                    -- | * git restore: Comando usado para desfazer alterações.
                    -- | * --source=HEAD: Indica que as alterações devem ser restauradas para o último commit (HEAD).
                    -- | * --staged: Restaura arquivos da área de preparação (staging).
                    vim.keymap.set("n", "<leader>r0", function()
                        local cmd = string.format(
                            "restore --source=%s %s %s %s",
                            "HEAD",
                            "--staged",
                            "--worktree",
                            "."
                        )
                        print(cmd)
                        vim.cmd.Git { cmd }
                    end, {
                        buffer = bufnr,
                        remap = false,
                        desc = "📝 git restore --source=HEAD --staged --worktree .",
                    })
                    --
                    --
                    --
                end, -- callback_end
            })
        end,

        keys = {
            -- 🧭 STATUS / GERAL
            { "<m-a>", "<CMD>Git add %:p<CR>", desc = "Git add" },
            { "<m-r>", "<CMD>Gread<CR>", desc = "Git read" },
            { "<m-w>", "<CMD>Gwrite<CR>", desc = "Git write" },
            -- { "ß", "<CMD>Git<CR>", desc = "Status" },
            -- { "©", "<CMD>Git commit %:p<CR>", desc = "Git commit" },

            -- 📂 Status e Arquivos
            { "<leader>gs", "<CMD>Git<CR>", desc = "📂 Git status" },
            { "<leader>gf", "<cmd>lua require('config.telescope').buffer_git_files()<cr>", desc = "🔍 Git files (Telescope)" },

            -- ➕➖ Add e Unadd
            -- 📌 ADD / UNADD
            { "<leader>ga", "<CMD>Git add %<CR>", desc = "➕ Git add buffer" },
            { "<leader>gu", "<CMD>Git rm --cached -f %<CR>", desc = "➖ Git un-add buffer" },

            -- 📝 COMMIT
            {
                "<leader>gc",
                function()
                    local msg = vim.fn.input("[commit msg] > ")
                    if msg == "" then return print("❌ Commit vazio.") end
                    vim.cmd.Git { string.format("commit -m '%s'", msg) }
                end,
                desc = "📝 Git commit",
            },
            {
                "<leader>gC",
                "<cmd>lua require('config.telescope').git_commits()<cr>",
                desc = "🔍 Ver commits (Telescope)",
            },

            -- 🚀 PUSH
            { "<leader>gp", function() vim.cmd.Git("push") end, desc = "🚀 git push" },
            {
                "<leader>gP",
                function()
                    local branch = vim.fn.system("git rev-parse --abbrev-ref HEAD"):gsub("%s+", "")
                    vim.cmd.Git { string.format("push --set-upstream origin %s", branch) }
                end,
                desc = "🚀 git push --set-upstream",
            },

            { "<leader>gww", function() require("config.git_worktree").pick_worktree() end, desc = "🔍 Worktrees (Telescope)" },
            {
                "<leader>gnw",
                function()
                    local path = vim.fn.input("[Path da nova worktree] > ")
                    if path == "" then return print "❌ Caminho não informado." end
                    local branch = vim.fn.input("[Branch para a worktree] > ")
                    if branch == "" then return print "❌ Branch não informada." end
                    vim.cmd.Git { string.format("worktree add %s %s", path, branch) }
                end,
                desc = "🔧 Criar nova worktree",
            },
            -- 🌿 BRANCH / CHECKOUT
            {
                "<leader>gnb",
                function()
                    local name = vim.fn.input("[branch name] > ")
                    if name == "" then return print("❌ Nome da branch vazio.") end
                    require("config.nvim_dev").app("git", { "checkout", "-b", name })
                end,
                desc = "🌿 Criar nova branch (checkout -b)",
            },
            {
                "<leader>gb",
                "<cmd>lua require('config.telescope').git_branches()<cr>",
                desc = "🔍 Listar branches (Telescope)",
            },

            {
                "<leader>gr0",
                function()
                    vim.cmd.Git("checkout -- %")
                end,
                desc = "♻️ Restaurar arquivo atual",
            },
            {
                "<leader>gr3",
                function()
                    local level = vim.fn.input("[HEAD~n] > ")
                    local cmd = "Git checkout HEAD -- %"
                    if level ~= "" then
                        local n = tonumber(level)
                        if not n then return print("Nível inválido") end
                        cmd = ("Git checkout HEAD~%d -- %%"):format(n)
                    end
                    vim.cmd(cmd)
                end,
                desc = "🔙 Restaurar arquivo de HEAD~n",
            },
            {
                "<leader>gr2",
                function()
                    local filepath = vim.fn.expand("%:p")
                    local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
                    if not git_root or git_root == "" then return print("Fora do repositório") end
                    local relative = filepath:sub(#git_root + 2)
                    local branch = vim.fn.input("[branch name] > ")
                    if branch == "" then
                        require("config.nvim_dev").app("git", { "checkout", "--", relative })
                    else
                        require("config.nvim_dev").app("git", { "checkout", branch, "--", relative })
                        print(("Sobrescrevendo %s com %s"):format(relative, branch))
                    end
                end,
                desc = "🔄 Substitui arquivo pelo de branch",
            },
            {
                "<leader>gr1",
                function()
                    local branch = vim.fn.input("[branch name] > ")
                    if branch == "" then
                        require("config.nvim_dev").app("git", { "checkout", "--", "." })
                    else
                        require("config.nvim_dev").app("git", { "checkout", branch, "--", "." })
                    end
                end,
                desc = "📂 Checkout todos arquivos (branch)",
            },

            -- 📋 CAT-FILE
            {
                "<leader>gmcat0",
                function()
                    local filepath = vim.fn.expand("%:p")
                    local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
                    if not git_root or git_root == "" then return print("Fora do repositório") end
                    local relative = filepath:sub(#git_root + 2)
                    local branch = vim.fn.input("Branch (vazio = staged): ")
                    if branch == nil then return end
                    local git_ref = (branch == "" and ":" .. relative) or (branch .. ":" .. relative)
                    require("config.nvim_dev").app("git", { "cat-file", "-p", git_ref })
                end,
                desc = "📋 Mostrar arquivo de branch ou staged",
            },
            {
                "<leader>gmcat1",
                function()
                    local filepath = vim.fn.expand("%:p")
                    local git_root = vim.fn.systemlist("git rev-parse --show-toplevel")[1]
                    if not git_root or git_root == "" then return print("Fora do repositório") end
                    local relative = filepath:sub(#git_root + 2)
                    local level = vim.fn.input("[HEAD~n] > ")
                    local args = { "cat-file", "-p", ":" .. relative }
                    if level ~= "" then
                        local n = tonumber(level)
                        if not n then return print("Nível inválido") end
                        args = { "cat-file", "-p", ("HEAD~%d:%s"):format(n, relative) }
                    end
                    require("config.nvim_dev").app("git", args)
                end,
                desc = "📋 Mostrar arquivo de HEAD~n",
            },

            -- 📦 STASH
            {
                "<leader>gx0",
                function()
                    local msg = vim.fn.input("[stash msg] > ")
                    if msg == "" then return print("❌ Stash vazio") end
                    vim.cmd.Git { string.format("stash save %s", msg) }
                end,
                desc = "📦 Stash save",
            },
            { "<leader>gx1", function() vim.cmd.Git { "stash" } end, desc = "📦 Stash" },
            { "<leader>gx2", function() vim.cmd.Git { "stash pop" } end, desc = "📦 Stash pop" },
            { "<leader>gx3", function() vim.cmd.Git { "stash list" } end, desc = "📦 Stash list" },

            -- 🔍 DIFF
            {
                "<leader>gd0",
                function()
                    local file = vim.fn.expand("%")
                    local level = vim.fn.input("[HEAD~n] > ")
                    local args = { "diff", "--cached", file }
                    if level ~= "" then
                        local n = tonumber(level)
                        if n == 0 then
                            args = { "diff", "--cached", "HEAD", file }
                        elseif n == 1 then
                            args = { "diff", "--cached", "HEAD~", file }
                        elseif n > 1 then
                            args = { "diff", "--cached", ("HEAD~%d"):format(n), file }
                        end
                    end

                    local Job = require("plenary.job")
                    local float = require("plenary.window.float").percentage_range_window(0.9, 0.8)
                    local count = 0

                    for _, key in ipairs({ "q", "<Esc>", "<CR>" }) do
                        vim.keymap.set("n", key, "<CMD>close!<CR>",
                            { buffer = float.bufnr, noremap = true, silent = true })
                    end

                    Job:new({
                        command = "git",
                        args = args,
                        on_stdout = vim.schedule_wrap(function(_, data)
                            vim.api.nvim_buf_set_lines(float.bufnr, count, count + 1, false, { data })
                            count = count + 1
                        end),
                        on_stderr = vim.schedule_wrap(function(_, data)
                            if data and data ~= "" then print(data) end
                        end),
                        on_exit = vim.schedule_wrap(function(self, code)
                            if code ~= 0 then
                                local result = vim.deepcopy(self:result())
                                vim.list_extend(result, self:stderr_result())
                                vim.fn.setqflist(result, "r")
                            end
                            vim.bo[float.bufnr].readonly = true
                            vim.bo[float.bufnr].buftype = "nofile"
                            vim.bo[float.bufnr].modifiable = false
                            vim.bo[float.bufnr].modified = false
                            vim.opt_local.wrap = false
                        end),
                    }):start()
                end,
                desc = "🔍 Diff staged vs HEAD~n",
            },

            -- 🤝 MERGE
            {
                "<leader>gm0",
                function()
                    local branch = vim.fn.input("[branch] > ")
                    if branch == "" then return print("❌ Branch não informada") end
                    local out = vim.fn.system(("git merge --no-ff %s --no-commit"):format(branch))
                    if vim.v.shell_error ~= 0 then return print("Erro no merge: " .. out) end
                    local msg = vim.fn.input("[commit msg] > ")
                    if msg == "" then msg = "join ..." end
                    vim.fn.system(("git commit -m '%s'"):format(msg))
                end,
                desc = "🤝 Merge no-ff com commit",
            },

            -- 🕹️ HEAD~n leitura
            {
                "<leader>gh0",
                function()
                    local level = vim.fn.input "[HEAD level] > "
                    if level == "" then return print "❌ HEAD vazio." end
                    vim.cmd(string.format("Gedit HEAD~%s:%%", level))
                end,
                desc = "🕹️ Gedit HEAD~<n>:% (arquivo antigo)",
            },

            -- 🆕 git init
            {
                "<leader>gi",
                function()
                    local dir = vim.fn.input "[dir name] > "
                    if dir == "" then return print("❌ Diretório vazio.") end
                    vim.fn.system(string.format("git init %s", dir))
                end,
                desc = "🆕 Git init em pasta",
            },

            -- dry ------------------
            -- dry-run= !clean -dfx
            {
                "<leader>gdry0",
                function()
                    require("config.nvim_dev").app(
                        "git",
                        { "clean", "-dfx" }
                    )
                end,
                desc = "❌ dry-run",
            },

            -- dry= !clean -df
            {
                "<leader>gdry1",
                function()
                    require("config.nvim_dev").app(
                        "git",
                        { "clean", "-df" }
                    )
                end,
                desc = "❌ dry",
            },

            {
                "<leader>gls",
                function()
                    require("config.nvim_dev").app("git", { "ls-files", "--others", "--exclude-standard" })
                end,
                desc = "📂 Arquivos untracked"
            },

            {
                "<leader>gr4",
                function()
                    local reflog = { "git", "reflog", "--pretty=%h %gs" }
                    require("telescope").extensions.advanced_git_search.checkout_reflog(reflog)
                end,
                desc = "🔍 Reflog (Telescope)"
            },
        }
    },
}
