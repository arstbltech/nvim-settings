local map = vim.keymap.set

-- Líder = espacio
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Moverse entre ventanas
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")

-- Salir del modo inserción rápido
map("i", "jk", "<Esc>")

-- Guardar y salir
map("n", "<leader>w", ":w<CR>")
map("n", "<leader>q", ":q<CR>")

-- Mover líneas seleccionadas
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")