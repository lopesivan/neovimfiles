if vim.g.neovide then
  vim.g.neovide_cursor_trail_legnth = 0
  vim.g.neovide_cursor_animation_length = 0
  -- vim.opt.guifont = "MesloLGMDZ Nerd Font Mono:h25"
  vim.opt.guifont = "DroidSansM Nerd Font Mono:h18"
  vim.keymap.set("n", "<c-/>", ":q!<CR>", { noremap = true, silent = true })
end
