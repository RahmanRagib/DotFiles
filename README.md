# DotFiles

Personal Linux dotfiles, grouped into one folder per application/config type so files with the same name (for example each app's `config.toml`) never collide.

## Layout

| Folder | Restore target |
| --- | --- |
| `bash/` | `~/.bashrc`, `~/.bash_profile`, `~/.bash_logout` |
| `zsh/` | `~/.zshrc` |
| `ox/` | `~/.oxrc` |
| `starship/` | `~/.config/starship.toml` |
| `hypr/` | `~/.config/hypr/` |
| `ghostty/` | `~/.config/ghostty/` |
| `nvim/` | `~/.config/nvim/` |
| `noctalia/` | `~/.config/noctalia/` |
| `darwan/` | `~/.config/darwan/` |
| `photocraft/` | `~/.config/photocraft/` |
| `vectorcraft/` | `~/.config/vectorcraft/` |
| `wordcraft/` | `~/.config/wordcraft/` |
| `luciole/` | `~/.config/luciole/` |
| `fontconfig/` | `~/.config/fontconfig/` |
| `environment.d/` | `~/.config/environment.d/` |
| `xdg-desktop-portal/` | `~/.config/xdg-desktop-portal/` |
| `mimeapps/` | `~/.config/mimeapps.list` |
| `wallpaper/` | `~/Wallpaper/` (referenced by Noctalia) |

## Notes

- Each folder holds only the user-editable config; logs, lock files, window state, `.bak`/`.save` backups, plugin caches, browser profiles, and history files are intentionally excluded.
- Noctalia's wallpaper paths in `noctalia/config.toml` point to `/home/rahmanragib/Wallpaper/ALLqk82.png`; copy `wallpaper/ALLqk82.png` there after restoring to keep the wallpaper working.
- After restoring `nvim/`, launch `nvim` once so `lazy.nvim` can install the pinned plugins from `lazy-lock.json`.
