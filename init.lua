-- Load base config
require('config')

-- Pyright exits when Neovim 0.11.0 refuses this request, so answer it.
-- A Neovim version with its own handler keeps that one.
local refresh = 'workspace/diagnostic/refresh'
vim.lsp.handlers[refresh] = vim.lsp.handlers[refresh] or function() return vim.NIL end

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end

---@type vim.Option
local rtp = vim.opt.rtp
rtp:prepend(lazypath)

require('lazy').setup({
  { import = 'config.core' },        -- Kickstart base plugins
  { import = 'config.mason' },        -- Mason
  { import = 'config.dap' },         -- Custom DAP modules (rust/js/etc):>
  { import = 'config.completion' },  -- Autocompletion config
  { import = 'config.ui' },          -- UI (icons, statusline, etc.)
  { import = 'config.lsp.plugins' },         -- LSP core + per-server
{ import = 'config.ai' }, -- Claude Code
}, {
  ui = {
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘', config = '🛠', event = '📅', ft = '📂',
      init = '⚙', keys = '🗝', plugin = '🔌', runtime = '💻',
      require = '🌙', source = '📄', start = '🚀', task = '📌', lazy = '💤 ',
    },
  },
})