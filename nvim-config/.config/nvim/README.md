# Neovim developer config

Modern Neovim setup (v0.12+) with lazy.nvim.

## Quick start

```bash
nvim            # or: vim / vi / v  (aliased in ~/.zshrc)
```

First launch installs plugins automatically. Wait until Lazy finishes, then restart once.

## Keybindings (leader = Space)

| Key | Action |
|-----|--------|
| `<leader><leader>` / `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>e` / `-` | File explorer (oil) |
| `<leader>cf` | Format buffer |
| `<leader>ca` | Code action |
| `<leader>cr` | Rename |
| `gd` / `gr` / `K` | Definition / refs / hover |
| `gcc` | Toggle comment |
| `s` | Flash jump |
| `<leader>gg` | Git status (fugitive) |
| `<leader>l` | Lazy plugin manager |
| `<leader>cm` | Mason (LSP installers) |

## LSP servers (Mason)

Auto-installed: `lua_ls`, `ts_ls`, `pyright`, `gopls`, `rust_analyzer`, `bashls`, `jsonls`, `yamlls`, `html`, `cssls`.

Add more with `:Mason`.

## Layout

```
~/.config/nvim/
  init.lua
  lua/config/   # options, keymaps, autocmds, lazy bootstrap
  lua/plugins/  # plugin specs
```
