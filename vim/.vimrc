set nocompatible
set encoding=utf-8
set history=1000
set hidden
set mouse=a

syntax on
set number
set relativenumber
set cursorline
set showcmd
set laststatus=2
set wildmenu
set lazyredraw

set expandtab
set shiftwidth=2
set softtabstop=2
set tabstop=2
set autoindent
set smartindent

set hlsearch
set incsearch
set ignorecase
set smartcase

set clipboard=unnamedplus

let mapleader = " "

nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <esc> :noh<return><esc>

nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

autocmd FileType javascript,json,html,css setlocal tabstop=2 shiftwidth=2
