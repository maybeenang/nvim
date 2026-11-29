vim.pack.add { Gh 'tummetott/reticle.nvim' }

require('reticle').setup {
  on_startup = {
    cursorline = true,
    cursorcolumn = false,
  },
  disable_in_insert = true,
}

vim.keymap.set('n', '<leader>ul', function() require('reticle').toggle_cursorline() end, { desc = 'Toggle cursorline' })
vim.keymap.set('n', '<leader>uc', function() require('reticle').toggle_cursorcolumn() end, { desc = 'Toggle cursorcolumn' })
