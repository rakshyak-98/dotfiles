-- Core editor options (developer defaults)
local opt = vim.opt
local g = vim.g

g.mapleader = " "
g.maplocalleader = "\\"

-- Disable netrw in favor of oil.nvim
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.termguicolors = true
opt.laststatus = 3
opt.showmode = false
opt.showcmd = true
opt.cmdheight = 1
opt.pumheight = 12
opt.conceallevel = 0

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true
opt.breakindent = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split"

opt.hidden = true
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.undolevels = 10000
opt.history = 1000

opt.splitbelow = true
opt.splitright = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.updatetime = 200
opt.timeoutlen = 300
opt.completeopt = "menu,menuone,noselect"
opt.wildmode = "longest:full,full"
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " " }

-- Prefer faster providers when available
g.python3_host_prog = vim.fn.exepath("python3")
