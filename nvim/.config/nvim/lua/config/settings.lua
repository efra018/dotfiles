-- local opt = vim.opt

-- Números de línea y columnas
vim.opt.signcolumn = "yes"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.colorcolumn = "80"

-- Comportamiento de interfaz y desplazamiento
vim.opt.scrolloff = 5
vim.opt.sidescrolloff = 5
vim.opt.wrap = false
vim.opt.title = true
vim.opt.termguicolors = true

-- Ratón y portapapeles del sistema
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

-- Indentación (2 espacios)
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Búsqueda inteligente (ignora mayúsculas salvo que escribas una)
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Ventanas divididas (splits) más naturales
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Historial persistente y tiempos de respuesta rápidos
vim.opt.undofile = true
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
