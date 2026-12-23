-- Automatically install and keep tools up to date.
-- Browse available package names with `:Mason`.

---@type LazySpec
return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  opts = {
    ensure_installed = {
      -- language servers
      "lua-language-server",
      "typescript-language-server",
      "pyright",
      "gopls",
      "rust-analyzer",
      "clangd",
      "html-lsp",
      "css-lsp",
      "json-lsp",
      "yaml-language-server",
      "taplo",
      "dockerfile-language-server",
      "bash-language-server",
      "tailwindcss-language-server",
      "marksman",
      -- formatters
      "stylua",
      -- debuggers
      "debugpy",
      -- treesitter parser compiler
      "tree-sitter-cli",
    },
  },
}
