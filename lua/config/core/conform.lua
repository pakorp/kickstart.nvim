-- lua/config/core/conform.lua
return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function() require('conform').format { async = true, lsp_format = 'fallback' } end,
      mode = '',
      desc = '[F]ormat buffer',
    },
  },
  opts = {
    notify_on_error = false,
    format_on_save = function(bufnr)
      local disable = { c = true, cpp = true }
      if disable[vim.bo[bufnr].filetype] then
        return nil
      end
      return { timeout_ms = 1000, lsp_format = 'fallback' }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      python = { 'black' },
      go = { 'goimports' },
      json = { 'prettier' },
      markdown = { 'prettier' },
      yaml = function(bufnr)
        local path = vim.api.nvim_buf_get_name(bufnr)
        if path:match 'helm/' or path:match 'charts/' then
          return { 'prettier' } -- Helm
        end
        return { 'yamlfmt' } -- Kubernetes / other YAML
      end,
    },
  },
}
