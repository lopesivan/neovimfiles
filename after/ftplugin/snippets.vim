" snippets.vim - snippets
" Maintainer: Ivan Lopes
" /home/ivan/.config/nvim-pde/after/ftplugin

if exists("b:loaded_snippets") || &cp
    finish
endif

let b:loaded_snippets = 1
let s:keepcpo     = &cpo
set cpo&vim

" ----------------------------------------------------------------------------

set foldmethod=marker

" ----------------------------------------------------------------------------

let &cpo= s:keepcpo
unlet s:keepcpo
" vim: fdm=marker:sw=4:sts=4:et
