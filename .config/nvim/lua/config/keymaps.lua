-- Only what differs from LazyVim's defaults:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set

map("i", "jk", "<esc>", { desc = "Exit insert mode" })

-- Move selected lines
map("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Keep the cursor steady
map("n", "J", "mzJ`z", { desc = "Join lines, keep cursor" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down, centred" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up, centred" })
map("x", "y", "ygv<Esc>", { desc = "Yank, stay at end of selection" })

-- n always searches forward and N backward; centre the match and open folds
map("n", "n", "'Nn'[v:searchforward].'zzzv'", { expr = true, desc = "Next result, centred" })
map("n", "N", "'nN'[v:searchforward].'zzzv'", { expr = true, desc = "Previous result, centred" })
map({ "n", "x" }, "gw", "*N", { desc = "Search word under cursor" })

-- Clipboard: paste or delete without overwriting what you copied
map("x", "<leader>p", [["_dP]], { desc = "Paste, keep clipboard" })
map({ "n", "x" }, "<leader>d", [["_d]], { desc = "Delete, keep clipboard" })
map({ "n", "x" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })
