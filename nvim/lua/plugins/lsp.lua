-- Language server behavior carried over from the previous profile.

---@type LazySpec
return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
    codelens = { enabled = true },
  },
}
