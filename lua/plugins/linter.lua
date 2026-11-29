vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }

local lint = require 'lint'

lint.linters_by_ft = {
  javascript = { 'eslint_d' },
  javascriptreact = { 'eslint_d' },
  typescript = { 'eslint_d' },
  typescriptreact = { 'eslint_d' },
  go = { 'golangcilint' },
}

-- Fungsi pembantu untuk cek file biome.json
local function has_biome(bufnr)
  local bufname = vim.api.nvim_buf_get_name(bufnr or 0)
  if bufname == '' then return false end
  return vim.fs.find({ 'biome.json', 'biome.jsonc' }, { path = bufname, upward = true })[1] ~= nil
end

-- Create autocommand
local lint_augroup = vim.api.nvim_create_augroup('lint', { clear = true })
vim.api.nvim_create_autocmd({ 'BufEnter', 'BufReadPost', 'BufWritePost', 'InsertLeave', 'TextChanged' }, {
  group = lint_augroup,
  callback = function(args)
    if vim.bo[args.buf].modifiable then
      if has_biome(args.buf) then
        -- Jika ada biome.json, jalankan linter biomejs
        lint.try_lint 'biomejs'
      else
        -- Jika tidak ada, jalankan linter sesuai linters_by_ft (eslint_d)
        lint.try_lint()
      end
    end
  end,
})
