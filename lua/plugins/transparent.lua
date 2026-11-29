vim.pack.add { Gh 'xiyaowong/transparent.nvim' }
require('transparent').setup {
  exclude_groups = {
    'CursorLine',
    'CursorLineNr',
  },
  extra_groups = {
    'NormalFloat',
    'FloatBorder',
    'NeoTreeNormal',
    'NeoTreeNormalNC',
    'NeoTreeEndOfBuffer',
    'TelescopeNormal',
    'TelescopeBorder',
    'TelescopePromptNormal',
    'TelescopePromptBorder',
    'TelescopePromptTitle',
    'TelescopePreviewTitle',
    'TelescopeResultsTitle',
    'WhichKeyNormal',
  },
  on_clear = function()
    require('transparent').clear_prefix 'BufferLine'
    require('transparent').clear_prefix 'NeoTree'
  end,
}
