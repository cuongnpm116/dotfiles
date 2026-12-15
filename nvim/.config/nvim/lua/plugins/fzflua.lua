require('fzf-lua').setup {
  winopts = {
    height = 0.95,
    width = 0.95,
  },
}

vim.keymap.set('n', '<leader>ff', '<cmd>FzfLua files<cr>')
vim.keymap.set('n', '<leader>fg', '<cmd>FzfLua live_grep<cr>')
vim.keymap.set('n', '<leader>fb', '<cmd>FzfLua buffers<cr>')
vim.keymap.set('n', '<leader>fh', '<cmd>FzfLua help_tags<cr>')
vim.keymap.set('n', '<leader>gf', '<cmd>FzfLua git_files<cr>')
vim.keymap.set('n', '<leader>gb', '<cmd>FzfLua git_blame<cr>')
