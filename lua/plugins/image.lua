vim.pack.add {
  Gh '3rd/image.nvim',
}

require('image').setup {
  backend = 'kitty',
  hijack_file_patterns = {
    '*.png',
    '*.jpg',
    '*.jpeg',
    '*.gif',
    '*.webp',
    '*.avif',
    '*.ico',
    '*.svg',
  },
}
