-- Extra autocommands. The bundled defaults live in the distribution's autocmd module.

-- Keep buffers editable:
--   * fixes "E21: Cannot make changes, 'modifiable' is off" on regular files
--   * lets you type in help/plugin panes (everything except terminal/prompt buffers)
local function make_modifiable(buf)
  if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_buf_is_loaded(buf) then return end
  local bo = vim.bo[buf]
  -- terminal and prompt buffers can never be modified
  if bo.buftype == "terminal" or bo.buftype == "prompt" then return end
  if not bo.modifiable then bo.modifiable = true end
  if bo.readonly then bo.readonly = false end
end

-- Run now *and* on the next tick: filetype plugins (help, ftplugins, etc.) often
-- set 'nomodifiable' after this autocmd fires, so a deferred pass wins over them.
local function force_modifiable(buf)
  make_modifiable(buf)
  vim.schedule(function() make_modifiable(buf) end)
end

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile", "BufWinEnter", "BufEnter", "FileType" }, {
  desc = "Force buffers to be modifiable",
  callback = function(args) force_modifiable(args.buf) end,
})

-- If anything turns 'modifiable' off later, put it straight back.
vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "modifiable",
  desc = "Keep buffers modifiable when something disables it",
  callback = function(args)
    if vim.v.option_new ~= "false" then return end
    local buf = args.buf ~= 0 and args.buf or vim.api.nvim_get_current_buf()
    vim.schedule(function() make_modifiable(buf) end)
  end,
})

-- LazyVim may load this file after buffers already exist (no-file startup), so
-- catch those buffers too.
for _, buf in ipairs(vim.api.nvim_list_bufs()) do
  force_modifiable(buf)
end

-- Force it on the current buffer on demand with `:Modifiable`
vim.api.nvim_create_user_command(
  "Modifiable",
  function() make_modifiable(vim.api.nvim_get_current_buf()) end,
  { desc = "Make the current buffer modifiable" }
)
