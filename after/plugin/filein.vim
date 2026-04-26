" filein.vim - Filein
" Maintainer: Ivan Lopes

if exists("g:loaded_filein") || v:version < 700 || &cp
    finish
endif
let g:loaded_filein = 1

function! SNentries(path) abort
  let path = substitute(a:path,'[\\/]$','','')
  let files = split(glob(path."/.*"),"\n")
  let files += split(glob(path."/*"),"\n")
  call map(files,'substitute(v:val,"[\\/]$","","")')
  call filter(files,'v:val !~# "[\\\\/]\\.\\.\\=$"')
  call filter(files,'!isdirectory(v:val)') " remove directories

  let filter_suffixes = substitute(escape(&suffixes, '~.*$^'), ',', '$\\|', 'g') .'$'
  call filter(files, 'v:val !~# filter_suffixes')

  return files
endfunction

function! SNFileByOffset(num) abort
  let file = expand('%:p')
  if empty(file)
    let file = getcwd() . '/'
  endif
  let num = a:num
  while num
    let files = SNentries(fnamemodify(file,':h'))
    if a:num < 0
      call reverse(sort(filter(files,'v:val <# file')))
    else
      call sort(filter(files,'v:val ># file'))
    endif
    if !empty(get(files,0,''))
      let file = get(files,0,'')
    end
    let num += (num > 0 ? -1 : 1)
  endwhile
  return file
endfunction

" I could not think of a better name
function! SNFirstFileByDirection(dir) abort
  let file = expand('%:p')
  if empty(file)
    let file = getcwd() . '/'
  endif
  let files = SNentries(fnamemodify(file,':h'))
  if a:dir > 0
    call reverse(sort(files))
  else
    call sort(files)
  endif

  return get(files,0,'')
endfunction

function! SNfnameescape(file) abort
  if exists('*fnameescape')
    return fnameescape(a:file)
  else
    return escape(a:file," \t\n*?[{`$\\%#'\"|!<")
  endif
endfunction

nnoremap <silent> ]f :<C-U>edit <C-R>=SNfnameescape(fnamemodify(SNFileByOffset(v:count1), ':.'))<CR><CR>
nnoremap <silent> [f :<C-U>edit <C-R>=SNfnameescape(fnamemodify(SNFileByOffset(-v:count1), ':.'))<CR><CR>
"nnoremap <silent> [F :<C-U>edit <C-R>=SNfnameescape(fnamemodify(SNFirstFileByDirection(-1), ':.'))<CR><CR>
"nnoremap <silent> ]F :<C-U>edit <C-R>=SNfnameescape(fnamemodify(SNFirstFileByDirection(1), ':.'))<CR><CR>

" vim: fdm=marker:sw=4:sts=4:et

