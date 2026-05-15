local opt = vim.opt

-- Números de línea
opt.number = true
opt.relativenumber = false

-- Indentación
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Búsqueda
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false

-- UI
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8

-- Splits intuitivos
opt.splitright = true
opt.splitbelow = true

-- Clipboard del sistema
opt.clipboard = "unnamedplus"
