---@param repo string
---@return string
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add({
  -- file explorer
  gh 'stevearc/oil.nvim',
  -- lsp status updates
  gh 'j-hui/fidget.nvim',
  -- lsp
  gh 'neovim/nvim-lspconfig',
  gh 'mason-org/mason.nvim',
  gh 'mason-org/mason-lspconfig.nvim',
  gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  -- formatter
  gh 'stevearc/conform.nvim',
  { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' },
  { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },
  -- fuzzy finder
  gh 'ibhagwan/fzf-lua',
  gh 'nvim-mini/mini.hipatterns',
  { src = gh 'catppuccin/nvim', name = 'catppuccin' },
}, { confirm = false })

require('fidget').setup {}

-- Iterate over all Lua files in the plugins directory and load them.
-- `vim.fs.dir()` iteration order is unspecified and must not be relied upon.
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if
    (type == 'file' or type == 'link')
    and file_name:match '%.lua$'
    and file_name ~= 'init.lua'
  then
    local module = file_name:gsub('%.lua$', '')
    require('plugins.' .. module)
  end
end
