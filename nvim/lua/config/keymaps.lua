-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.opt.clipboard = "unnamedplus"

-- CUT
map("n", "<D-x>", "dd", opts)
map("v", "<D-x>", "d", opts)

-- COPY
map("n", "<D-c>", '"+yy', opts)
map("v", "<D-c>", '"+y', opts)

-- PASTE
map("n", "<D-v>", '"+p', opts)
map("v", "<D-v>", '"+p', opts)
map("i", "<D-v>", "<C-r>+", opts)

-- SAVE
map("n", "<D-s>", ":w<CR>", opts)
map("i", "<D-s>", "<Esc>:w<CR>", opts)

-- UNDO-REDO
map("n", "<D-z>", "u", opts)
map("i", "<D-z>", "<Esc>ui", opts)
map("n", "<D-S-z>", "<C-r>", opts)

-- MOVE LINES
map("n", "<M-Up>", ":m .-2<CR>==", opts)
map("n", "<M-Down>", ":m .+1<CR>==", opts)
map("v", "<M-Up>", ":m '<-2<CR>gv=gv", opts)
map("v", "<M-Down>", ":m '>+1<CR>gv=gv", opts)

-- COMMENT
map("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment" })
map("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment" })

-- SELECT ALL
map("n", "<C-a>", "ggVG", opts)

-- FIND
map("n", "<C-f>", "/", opts)
