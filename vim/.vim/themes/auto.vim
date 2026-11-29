" Follow the system light/dark theme. ~/.local/bin/theme-sync writes the mode
" to ~/.config/theme-mode; we poll it and on FocusGained.
function! s:Apply(...) abort
  let l:f = expand('~/.config/theme-mode')
  let l:m = filereadable(l:f) ? get(readfile(l:f), 0, 'light') : 'light'
  if l:m ==# get(g:, 'theme_mode', '') | return | endif
  let g:theme_mode = l:m
  execute 'source ' . fnameescape(expand('~/.vim/themes/' . (l:m ==# 'dark' ? 'habamax' : 'light') . '.vim'))
endfunction

call s:Apply()
if has('timers')
  call timer_start(2000, function('s:Apply'), {'repeat': -1})
endif
augroup theme_auto
  autocmd!
  autocmd FocusGained * call s:Apply()
augroup END
