vim.o.number = true
vim.o.relativenumber = true

vim.o.wrap = false
vim.o.signcolumn = 'yes'
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.breakindent = true
vim.o.smartindent = true
vim.o.termguicolors = true

vim.o.laststatus = 3

vim.o.undofile = true
vim.o.swapfile = true

vim.o.ignorecase = true
vim.o.smartcase = true

-- vim.o.inccommand = 'split'

vim.o.scrolloff = 8

vim.o.mouse = ''

vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many', focus = false },
  virtual_text = true,
  jump = {
    on_jump = function(diagnostic, bufnr)
      if diagnostic then vim.diagnostic.open_float(bufnr) end
    end,
  },
}
