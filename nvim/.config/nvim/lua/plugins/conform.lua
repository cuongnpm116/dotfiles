require('conform').setup {
  format_on_save = {
    timeout_ms = 500,
    lsp_format = 'fallback',
  },
  formatters_by_ft = {
    lua = { 'stylua' },
    javascript = { 'prettierd' },
    typescript = { 'prettierd' },
    css = { 'prettierd' },
    json = { 'prettierd' },
    jsonc = { 'prettierd' },
    python = { 'isort', 'black' },
    c = { 'clang-format' },
  },
}
