vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '<leader>e', function()
  local bufname = vim.api.nvim_buf_get_name(0)
  local is_real_file = vim.bo.buftype == '' and bufname ~= '' and vim.fn.filereadable(bufname) == 1
  local in_cwd = is_real_file and vim.startswith(vim.fn.fnamemodify(bufname, ':p:h'), vim.fn.getcwd())

  if is_real_file and in_cwd then
    vim.cmd 'Neotree reveal'
  else
    vim.cmd 'Neotree toggle'
  end
end, { desc = 'NeoTree reveal/toggle', silent = true })

require('neo-tree').setup {
  auto_clean_after_session_restore = true,
  clipboard = {
    sync = 'global',
  },
  close_if_last_window = true,
  filesystem = {
    use_libuv_file_watcher = true,
    filtered_items = {
      visible = true,
    },
    window = {
      width = 30,
      mappings = {
        ['<leader>e'] = 'close_window',
      },
    },
  },
  source_selector = {
    winbar = true,
    statusline = false,
    show_scrolled_off_parent_node = false, -- ini masih full path, kalau bisa tampilkan foldernya saja
    sources = {
      { source = 'filesystem' },
      { source = 'git_status' },
      { source = 'buffers' },
    },
    truncation_character = '…', -- character to use when truncating the tab label
  },
  renderers = {
    file = {
      { 'indent' },
      { 'icon' },
      { 'name', use_git_status_colors = true },
      { 'diagnostics' },
      { 'git_status' },
    },
  },
  components = {
    name = function(config, node, state)
      local text = node.name
      local highlight = config.highlight or 'NeoTreeFileName'

      -- cek diagnostic severity untuk file ini
      local diag_lookup = state.diagnostics_lookup or {}
      local diag = diag_lookup[node:get_id()]

      if diag then
        local severity_map = {
          [vim.diagnostic.severity.ERROR] = 'DiagnosticError',
          [vim.diagnostic.severity.WARN] = 'DiagnosticWarn',
          [vim.diagnostic.severity.INFO] = 'DiagnosticInfo',
          [vim.diagnostic.severity.HINT] = 'DiagnosticHint',
        }
        highlight = severity_map[diag.severity_number] or highlight
      end

      return {
        text = text,
        highlight = highlight,
      }
    end,
  },
}
