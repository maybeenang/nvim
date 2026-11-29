vim.pack.add { Gh 'akinsho/bufferline.nvim' }
require('bufferline').setup {
  options = {
    numbers = 'ordinal',
    diagnostics = 'nvim_lsp',
    diagnostics_indicator = function(count, level, diagnostics_dict, context) return '(' .. count .. ')' end,
    show_buffer_close_icons = false,
    show_close_icon = false,
    show_tab_indicators = true,
    separator_style = 'thin',
    always_show_bufferline = true,
    offsets = {
      {
        filetype = 'neo-tree',
        text = 'File Explorer',
        text_align = 'left',
      },
    },
  },
}
