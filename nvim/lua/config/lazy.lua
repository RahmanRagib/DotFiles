-- Plugin manager bootstrap and spec loading.

local lazypath = vim.env.LAZY or vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not (vim.env.LAZY or (vim.uv or vim.loop).fs_stat(lazypath)) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system { "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup {
  spec = {
    -- Bundled defaults and their plugin set.
    {
      "LazyVim/LazyVim",
      import = "lazyvim.plugins",
      opts = {
        colorscheme = "astrodark",
        news = { lazyvim = false },
      },
    },
    -- Personal plugins and overrides.
    { import = "plugins" },
  },
  defaults = {
    -- Custom plugins load during startup; the bundled ones keep their own lazy rules.
    lazy = false,
    -- Prefer the latest git commit instead of outdated tagged releases.
    version = false,
  },
  ui = { title = "Vim" },
  -- No configured plugin uses LuaRocks, and hererocks is not available here.
  rocks = { enabled = false },
  install = { colorscheme = { "astrodark", "tokyonight", "habamax" } },
  checker = {
    enabled = true,
    notify = false,
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
}
