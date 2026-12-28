-- lua/config/window-zoom.lua
-- Alt-z: zoom the current window to the whole Neovim screen, press again to restore the layout.
-- Works in terminal mode too (e.g. the Claude Code split), without leaving it.
-- Alt-q: leave terminal mode (easier than <C-\><C-n> on layouts where \ needs AltGr).
local function toggle_zoom()
  if vim.t.zoom_restore then
    vim.cmd(vim.t.zoom_restore)
    vim.t.zoom_restore = nil
  else
    vim.t.zoom_restore = vim.fn.winrestcmd()
    vim.cmd('wincmd |')
    vim.cmd('wincmd _')
  end
end

vim.keymap.set({ 'n', 't' }, '<M-z>', toggle_zoom, { desc = 'Toggle zoom of current window' })
vim.keymap.set('t', '<M-q>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
