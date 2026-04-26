return {
  {
    "skywind3000/asynctasks.vim",
    event = "VeryLazy",
    dependencies = {
      "skywind3000/asynctasks.vim",
      "skywind3000/asyncrun.vim",
      "skywind3000/asyncrun.extra",
      "preservim/vimux",
    },
    init = function()
      vim.g.asynctasks_term_pos = "TAB"
    end,
  },
}

-- "AsyncRun -mode=term -pos=tmux python {file}",

-- :AsyncTask file-build
-- :AsyncTask file-run
-- :AsyncTaskList
-- $(VIM_FILEPATH)    # File name of current buffer with full path.
-- $(VIM_FILENAME)    # File name of current buffer without path.
-- $(VIM_FILEDIR)     # Full path of current buffer without the file name.
-- $(VIM_FILEEXT)     # File extension of current buffer.
-- $(VIM_FILETYPE)    # File type (value of &ft in vim)
-- $(VIM_FILENOEXT)   # File name of current buffer without path and extension.
-- $(VIM_PATHNOEXT)   # Current file name with full path but without extension.
-- $(VIM_CWD)         # Current directory (which :pwd returns).
-- $(VIM_RELDIR)      # File path relativize to current directory.
-- $(VIM_RELNAME)     # File name relativize to current directory.
-- $(VIM_ROOT)        # Project root directory.
-- $(VIM_CWORD)       # Word under cursor.
-- $(VIM_CFILE)       # File name under cursor.
-- $(VIM_CLINE)       # Cursor line number in current buffer
-- $(VIM_GUI)         # has('gui_runnin')?
-- $(VIM_VERSION)     # Value of v:version.
-- $(VIM_COLUMNS)     # Current screen width.
-- $(VIM_LINES)       # Current screen height.
-- $(VIM_SVRNAME)     # Value of v:servername.
-- $(VIM_PRONAME)     # Name of current project root directory
-- $(VIM_DIRNAME)     # Name of current directory
-- $(VIM_INIFILE)     # Full path name of current ini (.tasks) file.
-- $(VIM_INIHOME)     # Where the ini file locates.
--
--
--[[ exemplo de arquivo .tasks
# -- -------------------------------------------------------------------------
# -- um possível mapeamento seria:
# --          map <F5> :AsyncTask file-build<CR>
# --          map <F6> :AsyncTask file-run<CR>
# -- -------------------------------------------------------------------------
[file-build]
# macros in the "$(...)" form will be substituted,
# shell command, use quotation for filenames containing spaces
command=make
# working directory
cwd=$(VIM_FILEDIR)

[file-run]
command=make run
cwd=$(VIM_FILEDIR)
# output mode: run in a terminal
output=terminal
pos=tmux
# -- -------------------------------------------------------------------------
]]
