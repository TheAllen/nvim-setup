-- General editor options.

local opt = vim.opt

-- Make tools installed via Homebrew available to subprocesses (ruff, rg, etc.)
vim.env.PATH = vim.env.PATH .. ":/opt/homebrew/bin"

-- UI
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.showmode = false

-- Indentation (overridden per-filetype in autocmds.lua)
opt.expandtab = true
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Splits
opt.splitright = true
opt.splitbelow = true

-- Files
opt.undofile = true
opt.swapfile = false
opt.backup = false
opt.updatetime = 250

-- Mouse / clipboard
opt.mouse = "a"
opt.clipboard = "unnamedplus"

-- Completion behavior
opt.completeopt = { "menu", "menuone", "noselect" }

-- Disable netrw in favor of nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
