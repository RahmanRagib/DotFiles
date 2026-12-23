-- Extra Treesitter parsers, appended to the bundled defaults.

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "typescript",
      "tsx",
      "javascript",
      "json",
      "yaml",
      "toml",
      "html",
      "css",
      "go",
      "rust",
    },
  },
}
