-- Bootstrap the plugin manager, then hand over to the real setup in `lua/config/lazy.lua`.
-- This file only prepares the environment, so it should stay small.

-- On Windows, Neovim puts its cache in %TEMP% by default. Windows keeps wiping
-- that folder, which throws away the compiled bytecode cache and makes every
-- "cold" start much slower. Point the cache at a stable per-user location instead.
if
  jit
  and jit.os == "Windows"
  and vim.env.LOCALAPPDATA
  and (vim.env.XDG_CACHE_HOME == nil or vim.env.XDG_CACHE_HOME == "")
then
  vim.env.XDG_CACHE_HOME = vim.env.LOCALAPPDATA .. "/nvim-cache"
end

-- Enable the Lua module loader for compiled bytecode caching (faster startup)
if vim.loader then vim.loader.enable() end

-- Prefer the user-level Python that ships with pip/venv support. Without this,
-- Mason and the Python provider can pick up the Microsoft Store alias, which
-- cannot create virtual environments or install packages.
local python_bin = vim.env.LOCALAPPDATA and (vim.env.LOCALAPPDATA .. "/Python/bin")
if python_bin and vim.uv.fs_stat(python_bin .. "/python.exe") then vim.env.PATH = python_bin .. ";" .. vim.env.PATH end

-- Leader keys must be configured before the plugin specs are loaded.
vim.g.mapleader = " "
vim.g.maplocalleader = ","

require "config.lazy"
