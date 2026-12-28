-- lua/config/lsp/plugins/config.lua
-- Neovim 0.11 native LSP config + mason-lspconfig v2 (auto-enables installed servers)
return {
  {
    'neovim/nvim-lspconfig', -- provides default server configs (lsp/*.lua)
    dependencies = {
      'mason-org/mason.nvim',
      'mason-org/mason-lspconfig.nvim',
      'saghen/blink.cmp',
      { 'j-hui/fidget.nvim', opts = {} }, -- LSP progress spinner
    },
    config = function()
      require('config.lsp.on_attach').setup()

      -- Applies to every server
      vim.lsp.config('*', {
        capabilities = require('blink.cmp').get_lsp_capabilities(),
      })

      -- Per-server overrides (merged on top of nvim-lspconfig defaults)
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            completion = { callSnippet = 'Replace' },
          },
        },
      })

      -- Enables every Mason-installed server automatically
      require('mason-lspconfig').setup { automatic_enable = true }

      vim.diagnostic.config {
        severity_sort = true,
        float = { border = 'rounded', source = 'if_many' },
        underline = { severity = vim.diagnostic.severity.ERROR },
        virtual_text = { source = 'if_many', spacing = 2 },
      }
    end,
  },
}
