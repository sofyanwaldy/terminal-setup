local opt = vim.opt

opt.number = true
opt.relativenumber = true

opt.mouse = "a"
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true

opt.termguicolors=true
opt.autoindent=true
opt.smartindent = true
opt.wrap = false
opt.scrolloff = 10
opt.signcolumn = "yes"
opt.termguicolors = true
opt.updatetime = 250
opt.cursorline = true
opt.splitbelow = true
opt.splitright = true
opt.clipboard = "unnamedplus"

opt.ignorecase=true
opt.smartcase=true
opt.incsearch=true
opt.cursorline=true
opt.cursorcolumn=false

-- Disable netrw for nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

