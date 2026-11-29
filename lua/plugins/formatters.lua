vim.pack.add { Gh 'stevearc/conform.nvim' }

require('conform').setup {
  formatters_by_ft = {
    lua = { 'stylua' },
    blade = { 'blade-formatter' },
    javascript = { 'prettierd', 'biome', stop_after_first = true },
    javascriptreact = { 'prettierd', 'biome', stop_after_first = true },
    typescript = { 'prettierd', 'biome', stop_after_first = true },
    typescriptreact = { 'prettierd', 'biome', stop_after_first = true },
    json = { 'prettierd', 'biome', stop_after_first = true },
    jsonc = { 'prettierd', 'biome', stop_after_first = true },
    astro = { 'prettierd', 'biome', stop_after_first = false },
    yaml = { 'prettierd' },
    go = {
      'goimports-reviser',
      'gofmt',
      stop_after_first = true,
    },
    sql = { 'sql-formatter' },
  },
  formatters = {
    -- Menambahkan kondisi khusus untuk Biome
    biome = {
      condition = function(self, ctx)
        -- Hanya aktif jika menemukan biome.json atau biome.jsonc di direktori proyek
        return vim.fs.find({ 'biome.json', 'biome.jsonc' }, { path = ctx.filename, upward = true })[1] ~= nil
      end,
    },
    ['goimports-reviser'] = {
      command = 'goimports-reviser',
      args = { '-rm-unused', '-set-alias', '-format', '$FILENAME' },
      stdin = false,
    },
  },
  notify_on_error = true,
  format_after_save = function(bufnr)
    local enabled_filetypes = {
      lua = true,
      javascript = true,
      javascriptreact = true,
      typescript = true,
      typescriptreact = true,
      go = true,
      php = true,
      blade = true,
      json = true,
      jsonc = true,
      sql = true,
      astro = true,
      yaml = true,
    }
    if enabled_filetypes[vim.bo[bufnr].filetype] then
      return {
        lsp_fallback = true,
        async = true,
        timeout_ms = 500,
        quiet = true,
      }
    else
      return nil
    end
  end,
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })

vim.api.nvim_create_user_command('Format', function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ['end'] = { args.line2, end_line:len() },
    }
  end
  -- Memperbaiki sedikit typo: 'quite = true' menjadi 'quiet = true'
  require('conform').format { async = true, lsp_format = 'fallback', range = range, quiet = true }
end, { range = true })
