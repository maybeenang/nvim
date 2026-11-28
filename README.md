# nvim

Konfigurasi **Neovim** pribadi — migrasi dari lazy.nvim ke **`vim.pack`** bawaan (native plugin management, Neovim 0.12+), dengan struktur modular berbasis Lua.

## Karakteristik

- **Plugin manager native** (`vim.pack`) — tanpa dependency pihak ketiga untuk manajemen plugin
- **Auto-loading plugin modular**: setiap file di `lua/plugins/*.lua` dimuat otomatis (kecuali `init.lua`)
- Leader key: `,` (bukan default spasi)
- LSP native (folder `lsp/`): `lua_ls`, `emmet_language_server`
- Nerd Font dipersyaratkan (`vim.g.have_nerd_font = true`)

## Plugin (dari `lua/plugins/`)

autopairs, autotag, bufferline, comments, completion, copilot, debug, fidget, folding, formatters, gitsigns, indent, linter, mini (statusline/UI), dan lainnya — lihat folder `lua/plugins/` untuk daftar lengkap.

## Opsi Editor Utama

- Relative number + cursorline, clipboard `unnamedplus`, undo persistent
- Smart case search, indent 2 spasi, `laststatus=3` (global statusline)
- Scroll offset 10, confirm dialog, split kanan/bawah

## Instalasi

```bash
git clone https://github.com/maybeenang/nvim.git ~/.config/nvim
```

Buka Neovim — plugin akan di-download oleh `vim.pack` pada menjalankan pertama (jalankan `:pack.updateall` bila perlu sinkronisasi). Pastikan Nerd Font terpasang di terminal.

## Struktur

```
├── init.lua              # Entry point (loader, leader key)
├── health.lua            # Health check kustom
├── lsp/                  # Konfigurasi LSP server
└── lua/
    ├── config/           # options, keymap, diagnostic, augroup
    └── plugins/          # Satu file per plugin (auto-loaded)
```

## Format

Stylua terkonfigurasi (`.stylua.toml`) — jalankan `stylua .` sebelum commit.

## Lisensi

Tidak dideklarasikan — konfigurasi pribadi, gunakan bebas sebagai referensi.
