-- Options are loaded after the bundled defaults, so anything set here wins.

vim.opt.number = true -- absolute line number on the cursor line
vim.opt.relativenumber = true -- relative numbers on every other line
vim.opt.signcolumn = "yes" -- always reserve the sign column
vim.opt.wrap = false -- keep long lines on one row
vim.opt.scrolloff = 8 -- keep context around the cursor
vim.opt.spell = false -- spellcheck off by default

-- Personal local leader, applied before any buffer-local mappings are created.
vim.g.maplocalleader = ","

-- Perl and Ruby are not installed, so skip their optional providers instead of
-- reporting them as health problems.
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
