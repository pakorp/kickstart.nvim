-- lua/config/ai/opencode.lua
-- OpenCode (multi-model agent) in a side terminal.
-- Uses snacks.terminal directly: opencode.nvim needs Neovim 0.12+.
local opts = { win = { position = 'right', width = 0.4 } }

local function toggle() require('snacks.terminal').toggle('opencode', opts) end

-- Put a file (or line range) reference into OpenCode's prompt, without submitting
local function send(range)
  local path = vim.fn.expand '%:p'
  if path == '' then return vim.notify('Buffer has no file', vim.log.levels.WARN) end
  local ref = vim.fn.fnamemodify(path, ':.')
  if range then
    local a, b = vim.fn.line 'v', vim.fn.line '.'
    ref = ('%s:%d-%d'):format(ref, math.min(a, b), math.max(a, b))
  end
  if vim.bo.modified then vim.notify('Unsaved changes: OpenCode reads the file from disk', vim.log.levels.WARN) end
  local term, created = require('snacks.terminal').get('opencode', opts)
  if not term then return end
  -- A new TUI needs a moment before it accepts input
  vim.defer_fn(function()
    if not term:buf_valid() then return end
    vim.fn.chansend(vim.bo[term.buf].channel, ref .. ' ')
    term:show():focus()
  end, created and 3000 or 0)
end

return {
  'folke/snacks.nvim',
  keys = {
    { '<leader>o', nil, desc = '[O]penCode' },
    { '<leader>oo', toggle, desc = 'Toggle OpenCode' },
    { '<leader>ob', function() send(false) end, desc = 'Send buffer path' },
    { '<leader>os', function() send(true) end, mode = 'x', desc = 'Send selection reference' },
  },
}
