-- Extra keymaps. The bundled defaults live in the distribution's keymap module.

-- Keep the plugin-manager entry point but give it a neutral label in the UI.
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Plugins" })
