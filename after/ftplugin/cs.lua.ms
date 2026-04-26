-- make.lua - make
-- Maintainer: Ivan Lopes
-- /home/ivan/.config/nvim-repo/neovim-pde/after/ftplugin

vim.opt_local.tabstop     = 4
vim.opt_local.softtabstop = 4
vim.opt_local.shiftwidth  = 4
vim.opt_local.textwidth   = 78

vim.opt_local.wrap        = false
vim.opt_local.smartcase   = true
vim.opt_local.infercase   = true

vim.opt_local.tabstop    = 4     --  Size of a hard tabstop (ts).
vim.opt_local.shiftwidth = 4  -- Size of an indentation (sw).
vim.opt_local.expandtab  = true
vim.opt_local.autoindent = true   -- Copy indent from current line when starting a new line (ai).

vim.g.easy_align_delimiters = {
  -- aperto f
  ['#'] = {
      ['pattern'] = '#',
	  ['ignore_groups'] = {'string'},
  },

  -- aperto \
  ['\\'] = {
      ['pattern'] = '\\\\',
      ['left_margin'] = 1,
      ['right_margin'] = 1,
      ['indentation'] = 'deep',
      ['stick_to_left'] = 0,
	  ['ignore_groups'] = {'string'},
  },
  -- aperto ]
  ['|'] = {
      ['pattern'] = '|',
      ['left_margin'] = 1,
      ['right_margin'] = 1,
      ['indentation'] = 'deep',
      ['stick_to_left'] = 0,
	  ['ignore_groups'] = {'string'},
  },

  -- aperto <
  ['<'] = {
      ['pattern'] = '<<',
      ['ignore_groups'] = {'String'},
      ['ignore_unmatched'] = 0
  },

  -- aperto f
  ['f'] = {
      ['pattern'] = ' \\ze\\S\\+\\s*[;=]',
      ['left_margin'] = 0,
      ['right_margin'] = 0
  },

  -- aperto ]
  [']'] = {
      ['pattern'] = '[[\\]]',
      ['left_margin'] = 0,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },

  -- aperto )
  [')'] = {
      ['pattern'] = '[()]',
      ['left_margin'] = 0,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },

  -- aperto (
  ['('] = {
      ['pattern'] = '(',
      ['left_margin'] = 0,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },

  -- aperto w
  ['w'] = {
      ['pattern'] = '\\w',
      ['left_margin'] = 0,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },

  -- aperto _
  ['_'] = {
      ['pattern'] = '_\\w',
      ['left_margin'] = 1,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },
  -- aperto ,
  [','] = {
      ['pattern'] = '\\w\\+,',
      ['delimiter_align'] = 'l',
      ['left_margin'] = 0,
      ['right_margin'] = 0,
      ['stick_to_left'] = 0
  },


}

vim.g.projectionist_heuristics = {
  ['*.cs'] = {
    ['*.cs'] = {
      ['run'] = 'java -jar {}.jar',
      ['clean'] = 'rm {}.jar',
      ['start'] = 'kotlinc-jvm',
      ['make'] = 'dotnet build /workspace/kiko/ProjetoNovo/ProjetoNovo.csproj /property:GenerateFullPaths=true /consoleloggerparameters:NoSummary',
      -- ['dispatch'] = 'echo "{file}"',
      ['type'] = 'cs'
    },
  }
}

-- csc
-- mono

vim.keymap.set("n", "<space><CR>", "<Cmd>Make<CR>", {noremap = true, silent = true})
-- vim: fdm=marker:sw=4:sts=4:et
