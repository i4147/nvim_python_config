vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.lazyvim_python_lsp = "ty" or "pyright"

vim.g.lazyvim_python_ruff = "ruff"
vim.g.loaded_gzip = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_netrwPlugin = 1 -- set this to 0 if you use :Ex for file browsing
local o = vim.opt
o.clipboard = "unnamedplus"
o.completeopt = { "menu", "menuone", "noselect", "popup" }
o.cursorline = true
o.expandtab = true
o.ignorecase = true
o.mouse = "a"
o.number = true
o.relativenumber = true
o.scrolloff = 8
o.shiftwidth = 4
o.signcolumn = "yes"
o.smartcase = true
o.smartindent = true
o.splitbelow = true
o.splitright = true
o.tabstop = 4
o.termguicolors = true
o.timeoutlen = 400
o.undofile = true
o.updatetime = 250
o.wildmenu = true
o.wildmode = { "longest:full", "full" }
o.wrap = false
vim.diagnostic.config {
  virtual_text = { spacing = 2, prefix = "●" },
  severity_sort = true,
  float = { border = "rounded" },
  signs = true,
}
