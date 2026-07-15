-- General keymaps. Plugin-specific maps live with each plugin spec.
-- Leader is <Space>.

local map = vim.keymap.set

-- File ops
map("n", "<leader>w", "<cmd>w<CR>",  { desc = "Save file" })
map("n", "<leader>W", "<cmd>wa<CR>", { desc = "Save all files" })
map("n", "<leader>q", "<cmd>q<CR>",  { desc = "Quit window" })
map("n", "<leader>Q", "<cmd>qa!<CR>", { desc = "Force quit all" })

-- Clear search highlight
map("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Buffers
map("n", "<leader>bn", "<cmd>bnext<CR>",     { desc = "Next buffer" })
map("n", "<leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<CR>",   { desc = "Delete buffer" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Window splits
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Split vertical" })
map("n", "<leader>sh", "<cmd>split<CR>",  { desc = "Split horizontal" })
map("n", "<leader>sc", "<cmd>close<CR>",  { desc = "Close split" })

-- Resize with arrows
map("n", "<C-Up>",    "<cmd>resize +2<CR>",          { desc = "Resize up" })
map("n", "<C-Down>",  "<cmd>resize -2<CR>",          { desc = "Resize down" })
map("n", "<C-Left>",  "<cmd>vertical resize -2<CR>", { desc = "Resize left" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Resize right" })

-- Stay centered when scrolling / searching
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Move selected lines up/down in visual mode
-- Use "x" (Visual only) rather than "v" (Visual + Select) so these don't
-- fire while a snippet placeholder is highlighted in Select mode.
map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Move lines up/down (VS Code style)
map("n", "<A-j>", "<cmd>m .+1<CR>==",      { desc = "Move line down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==",      { desc = "Move line up" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move line down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move line up" })
map("x", "<A-j>", ":m '>+1<CR>gv=gv",      { desc = "Move selection down" })
map("x", "<A-k>", ":m '<-2<CR>gv=gv",      { desc = "Move selection up" })

-- Keep selection after indent shift
map("x", "<", "<gv")
map("x", ">", ">gv")

-- Better paste over selection (don't yank replaced text)
map("x", "p", '"_dP')

-- Quick escape from insert mode
map("i", "jk", "<Esc>")
