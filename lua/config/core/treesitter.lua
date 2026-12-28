-- lua/config/core/treesitter.lua
-- nvim-treesitter `main` branch: needs Neovim 0.12+ and tree-sitter-cli (installed by Mason)
local parsers = {
  'bash', 'c', 'diff', 'html', 'lua', 'luadoc', 'markdown', 'markdown_inline', 'query', 'vim', 'vimdoc',
}

local function start(buf, lang)
  if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf, lang) then return end
  if vim.treesitter.query.get(lang, 'indents') then
    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end
end

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    dependencies = { 'mason-org/mason.nvim' }, -- puts tree-sitter-cli on PATH
    config = function()
      local ts = require 'nvim-treesitter'
      local function can_install() return vim.fn.executable 'tree-sitter' == 1 end
      if can_install() then ts.install(parsers) end

      -- Highlight and indent; install a missing parser the first time it is needed
      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('config-treesitter', { clear = true }),
        callback = function(ev)
          local lang = vim.treesitter.language.get_lang(ev.match)
          if not lang then return end
          if vim.list_contains(ts.get_installed 'parsers', lang) then
            start(ev.buf, lang)
          elseif can_install() and vim.list_contains(ts.get_available(), lang) then
            ts.install(lang):await(function(err)
              if not err then vim.schedule(function() start(ev.buf, lang) end) end
            end)
          end
        end,
      })
    end,
  },
}
