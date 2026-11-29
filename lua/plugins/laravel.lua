vim.pack.add { Gh 'ricardoramirezr/blade-nav.nvim' }

require('blade-nav').setup {
  close_tag_on_complete = true,
  integrations = {
    cmp = false,
    coq = false,
  },
}
