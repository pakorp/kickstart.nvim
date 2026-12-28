-- lua/config/mason/init.lua
return {
  { 'mason-org/mason.nvim', opts = {} },
  {
    'WhoIsSethDaniel/mason-tool-installer.nvim',
    dependencies = { 'mason-org/mason.nvim' },
    config = function()
      require('mason-tool-installer').setup {
        ensure_installed = {
          -- LSP servers
          'lua-language-server', 'gopls', 'pyright', 'rust-analyzer',
          'bash-language-server', 'json-lsp', 'yaml-language-server', 'marksman', 'taplo',
          'vtsls', -- TypeScript / JavaScript
          -- Linters
          'golangci-lint', 'flake8', 'shellcheck', 'yamllint', 'jsonlint', 'markdownlint', 'eslint_d',
          -- Formatters
          'stylua', 'black', 'goimports', 'yamlfmt', 'prettier',
          -- Debug adapters
          'js-debug-adapter', 'codelldb', 'delve',
          -- Builds nvim-treesitter parsers
          'tree-sitter-cli',
        },
        auto_update = false,
        run_on_start = true,
      }
    end,
  },
}
