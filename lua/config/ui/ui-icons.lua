-- lua/config/ui/ui-icons.lua
-- Nerd Font gutter signs for gitsigns (no-op while have_nerd_font = false)
return {
  {
    'lewis6991/gitsigns.nvim',
    opts = function(_, opts)
      if vim.g.have_nerd_font then
        opts.signs = {
          add = { text = '▎' },
          change = { text = '▎' },
          delete = { text = '▁' },
          topdelete = { text = '▔' },
          changedelete = { text = '▎' },
        }
      end
    end,
  },
}
