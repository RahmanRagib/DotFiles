# Vim

A personal Neovim profile powered by [lazy.nvim](https://github.com/folke/lazy.nvim) and the bundled defaults from the distribution.

## Layout

- `init.lua` – bootstraps the plugin manager and sets the leader keys.
- `lua/config/lazy.lua` – plugin specs, install settings and startup performance.
- `lua/config/options.lua` – editor options.
- `lua/config/keymaps.lua` – personal keymaps.
- `lua/config/autocmds.lua` – personal autocommands.
- `lua/plugins/` – plugin overrides (dashboard, colorscheme, tools, Treesitter).

## Installation

Back up any existing profile, then start Neovim:

```shell
nvim
```

The plugin manager installs anything that is missing on first launch.
