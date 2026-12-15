vim.cmd.colorscheme 'catppuccin-mocha'

local groups = {
  'Normal',
  'NormalNC',
  'NormalFloat',
  'FloatBorder',
  'SignColumn',
  'EndOfBuffer',
  'LineNr',
  'FoldColumn',
  'StatusLine',
  'StatusLineNC',
}

for _, group in ipairs(groups) do
  vim.api.nvim_set_hl(0, group, { bg = 'NONE' })
end
