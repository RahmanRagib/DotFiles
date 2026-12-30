# DotFiles

Personal Linux dotfiles, grouped into one folder per application/config type so files with the same name (for example each app's `config.toml`) never collide.

## Layout

| Folder | Restore target |
| `starship/` | `~/.config/starship.toml` |
| `hypr/` | `~/.config/hypr/` |
| `ghostty/` | `~/.config/ghostty/` |
| `nvim/` | `~/.config/nvim/` |
| `noctalia/` | `~/.config/noctalia/` |
| `darwan/` | `~/.config/darwan/` |


## Notes

- Each folder holds only the user-editable config; logs, lock files, window state, `.bak`/`.save` backups, plugin caches, browser profiles, and history files are intentionally excluded.
- Noctalia's wallpaper paths in `noctalia/config.toml` point to `/home/rahmanragib/Pictures/Wallpapers/catpuccin.jpg`; copy `wallpaper/catpuccin.jpg` there after restoring to keep the wallpaper working.
- After restoring `nvim/`, launch `nvim` once so `lazy.nvim` can install the pinned plugins from `lazy-lock.json`.
