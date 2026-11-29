local function get_typescript_server_path(root_dir)
  local project_roots = vim.fs.find('node_modules', { path = root_dir, upward = true, limit = math.huge })
  for _, project_root in ipairs(project_roots) do
    local match = vim.fs.joinpath(project_root, 'typescript', 'lib')
    if vim.uv.fs_stat(vim.fs.joinpath(match, 'typescript.js')) then
      return match
    end
  end

  local mason_ts = vim.fs.joinpath(
    vim.fn.stdpath('data'),
    'mason',
    'packages',
    'typescript-language-server',
    'node_modules',
    'typescript',
    'lib'
  )
  if vim.uv.fs_stat(vim.fs.joinpath(mason_ts, 'typescript.js')) then
    return mason_ts
  end

  local vtsls_ts = vim.fs.joinpath(
    vim.fn.stdpath('data'),
    'mason',
    'packages',
    'vtsls',
    'node_modules',
    '@vtsls',
    'language-server',
    'node_modules',
    'typescript',
    'lib'
  )
  if vim.uv.fs_stat(vim.fs.joinpath(vtsls_ts, 'typescript.js')) then
    return vtsls_ts
  end

  return ''
end

return {
  before_init = function(_, config)
    config.init_options = config.init_options or {}
    config.init_options.typescript = config.init_options.typescript or {}
    config.init_options.typescript.tsdk = get_typescript_server_path(config.root_dir)
  end,
}
