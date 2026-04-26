local M = {}

function M.run(user_opts)
	local conf = require("telescope.config").values
	local finders = require("telescope.finders")
	local make_entry = require("telescope.make_entry")
	local pickers = require("telescope.pickers")

	local flatten = vim.tbl_flatten

	-- defaults + override por user_opts
	local defaults = {
		cwd = vim.loop.cwd(),
		shortcuts = {
			l = "*.lua",
			v = "*.vim",
			n = "*.{vim,lua}",
			c = "*.c",
			r = "*.rs",
			g = "*.go",
			m = "*.md",
		},
		pattern = "%s",
		debounce = 100,
		prompt_title = "Live Grep (with shortcuts)",
	}

	local opts = vim.tbl_deep_extend("force", defaults, user_opts or {})

	local custom_grep = finders.new_async_job({
		command_generator = function(prompt)
			if not prompt or prompt == "" then
				return nil
			end

			local prompt_split = vim.split(prompt, "  ") -- 2 espaços
			local args = { "rg" }

			if prompt_split[1] then
				table.insert(args, "-e")
				table.insert(args, prompt_split[1])
			end

			if prompt_split[2] then
				table.insert(args, "-g")
				local key_or_glob = prompt_split[2]
				local pattern = opts.shortcuts[key_or_glob] or key_or_glob
				table.insert(args, string.format(opts.pattern, pattern))
			end

			return flatten({
				args,
				{
					"--color=never",
					"--no-heading",
					"--no-ignore",
					"--with-filename",
					"--line-number",
					"--column",
					"--smart-case",
				},
			})
		end,
		entry_maker = make_entry.gen_from_vimgrep(opts),
		cwd = opts.cwd,
	})

	local picker = pickers.new(opts, {
		debounce = opts.debounce,
		prompt_title = opts.prompt_title,
		finder = custom_grep,
		previewer = conf.grep_previewer(opts),
		sorter = require("telescope.sorters").empty(),
	})

	picker:find()
end

return M
