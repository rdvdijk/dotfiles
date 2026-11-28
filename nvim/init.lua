vim.opt.number = true

vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- Undo and swap files already default to ~/.local/state/nvim. The default
-- backupdir starts with ".", so point it there too to keep backups out of
-- the working directory. Nvim only auto-creates the default backupdir.
vim.opt.undofile = true
local backupdir = vim.fn.stdpath('state') .. '/backup'
vim.fn.mkdir(backupdir, 'p')
vim.opt.backupdir = backupdir .. '//'

local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    'git', 'clone', '--filter=blob:none', '--branch=stable',
    'https://github.com/folke/lazy.nvim.git', lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error('Failed to clone lazy.nvim:\n' .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  {
    'nvim-lualine/lualine.nvim',
    opts = { options = { theme = 'solarized' } },
  },
})

-- Substitute over the whole buffer without moving the view or replacing the
-- last search pattern.
local function substitute_all(pattern, replacement)
  local view = vim.fn.winsaveview()
  vim.cmd('keeppatterns %s/' .. pattern .. '/' .. replacement .. '/ge')
  vim.fn.winrestview(view)
end

vim.keymap.set('n', '<C-j>', 'gwip', { desc = 'Reflow paragraph' })
vim.keymap.set('n', '<C-k>', function() substitute_all([[\s\+$]], '') end,
  { desc = 'Strip trailing whitespace' })
vim.keymap.set('n', '<C-h>', function() substitute_all([[\t]], ' ') end,
  { desc = 'Replace tabs with a space' })

vim.keymap.set('n', '<Leader>0', ':.!dlen<CR>', { desc = 'Disc length' })
vim.keymap.set('n', '<Leader>1', ':.!d1len<CR>', { desc = 'Disc 1 length' })
vim.keymap.set('n', '<Leader>2', ':.!d2len<CR>', { desc = 'Disc 2 length' })
vim.keymap.set('n', '<Leader>3', ':.!d3len<CR>', { desc = 'Disc 3 length' })
