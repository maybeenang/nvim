# nvim

A personal **Neovim** configuration, migrated from lazy.nvim to the native **`vim.pack`** plugin manager (Neovim 0.12+), with a modular Lua structure.

## Highlights

- **Native plugin management** (`vim.pack`), no third-party plugin manager dependency
- **Modular auto-loading**: every file in `lua/plugins/*.lua` is loaded automatically (except `init.lua`)
- Leader key: `,`
- Native LSP (`lsp/` folder): `lua_ls`, `emmet_language_server`
- Requires a Nerd Font (`vim.g.have_nerd_font = true`)

## Plugins (from `lua/plugins/`)

autopairs, autotag, bufferline, comments, completion, copilot, debug, fidget, folding, formatters, gitsigns, indent, linter, mini (statusline/UI), and more. See the `lua/plugins/` folder for the full list.

## Key Editor Options

- Relative numbers + cursorline, `unnamedplus` clipboard, persistent undo
- Smart case search, 2-space indent, `laststatus=3` (global statusline)
- Scroll offset 10, confirm dialogs, splits open right/below

## Installation

```bash
git clone https://github.com/maybeenang/nvim.git ~/.config/nvim
```

Open Neovim; `vim.pack` downloads plugins on first run (use `:pack.updateall` if a manual sync is needed). Make sure a Nerd Font is installed in your terminal.

## Structure

```
├── init.lua              # Entry point (loader, leader key)
├── health.lua            # Custom health check
├── lsp/                  # LSP server configurations
└── lua/
    ├── config/           # options, keymap, diagnostic, augroup
    └── plugins/          # One file per plugin (auto-loaded)
```

## Formatting

Stylua is configured (`.stylua.toml`); run `stylua .` before committing.

## License

No license declared. Personal configuration, feel free to use it as a reference.
