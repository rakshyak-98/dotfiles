" Classic Vim config kept as a fallback.
" Prefer Neovim: ~/.config/nvim (run `nvim` or aliased `vim`).
" This file stays intentionally light for plain `vim` sessions.

set nocompatible
set encoding=utf-8
set history=1000
set hidden
set mouse=a

syntax on
set number
set relativenumber
set showcmd
set laststatus=2
set lazyredraw
set cursorline
set signcolumn=yes
set scrolloff=8
set termguicolors

set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set autoindent
set smartindent
set breakindent

set hlsearch
set incsearch
set ignorecase
set smartcase

set clipboard=unnamedplus
set undofile
set noswapfile
set splitbelow
set splitright
set updatetime=200
set wildmenu
set wildmode=full

let mapleader = " "

nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <esc> :noh<return><esc>

" Theme: follows the system light/dark setting (themes/auto.vim reads ~/.config/theme-mode).
" Pin one instead by sourcing themes/light.vim or themes/habamax.vim.
source ~/.vim/themes/auto.vim

augroup vimrc_basics
  autocmd!
  autocmd FileType javascript,typescript,json,html,css,lua setlocal tabstop=2 shiftwidth=2 softtabstop=2
  autocmd FileType python,rust,c,cpp setlocal tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType go setlocal noexpandtab tabstop=4 shiftwidth=4
augroup END

" Tip: for LSP, Telescope, Treesitter, and Mason — use Neovim:
"   nvim
" Config lives at ~/.config/nvim
