---@type LazySpec
return {
  "folke/snacks.nvim",
  -- Registered in `init` so it exists before the dashboard first opens on UIEnter.
  -- Snacks flips `modifiable` off after every render, so restore it afterwards.
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = { "SnacksDashboardOpened", "SnacksDashboardUpdatePost" },
      desc = "Keep the snacks dashboard modifiable",
      callback = function(args)
        local buf = args.buf ~= 0 and args.buf or vim.api.nvim_get_current_buf()
        if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf) then
          vim.bo[buf].modifiable = true
          vim.bo[buf].readonly = false
        end
      end,
    })
  end,
  opts = function(_, opts)
    -- Nerd Font glyphs are written as codepoints so the source stays readable
    -- and does not depend on file encoding. Each button gets its own UI icon.
    local function icon(codepoint) return vim.fn.nr2char(codepoint) .. " " end

    opts.dashboard = opts.dashboard or {}
    opts.dashboard.preset = opts.dashboard.preset or {}

    opts.dashboard.preset.header = [[

╔═╗     ╔═╗ ╔═══════╗ ╔═══════╗ ╔═╗     ╔═╗ ╔═╗ ╔═╗     ╔═╗
║ ╚═══╗ ║ ║ ║ ╔═════╝ ║ ╔═══╗ ║ ║ ║     ║ ║ ╚═╝ ║ ╚═╗ ╔═╝ ║
║ ╔═╗ ╚═╝ ║ ║ ╚═══╗   ║ ║   ║ ║ ║ ║     ║ ║ ╔═╗ ║   ╚═╝   ║
║ ║ ╚═╗   ║ ║ ╔═══╝   ║ ║   ║ ║ ║ ╚═╗ ╔═╝ ║ ║ ║ ║ ╔═════╗ ║
║ ║   ╚═╗ ║ ║ ╚═════╗ ║ ╚═══╝ ║ ╚═╗ ╚═╝ ╔═╝ ║ ║ ║ ║     ║ ║
╚═╝     ╚═╝ ╚═══════╝ ╚═══════╝   ╚═════╝   ╚═╝ ╚═╝     ╚═╝
]]

    opts.dashboard.preset.keys = {
      { icon = icon(0xf15b), key = "n", desc = "New File", action = ":ene | startinsert" },
      { icon = icon(0xf002), key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
      { icon = icon(0xf017), key = "o", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
      { icon = icon(0xf07b), key = "e", desc = "Explorer", action = ":lua Snacks.explorer()" },
      {
        icon = icon(0xf013),
        key = "c",
        desc = "Find Config",
        action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
      },
      {
        icon = icon(0xf0c7),
        key = "s",
        desc = "Last Session",
        action = ":lua require('persistence').load({ last = true })",
      },
      { icon = icon(0xf487), key = "p", desc = "Plugins", action = ":Lazy" },
    }

    opts.dashboard.formats = vim.tbl_deep_extend("force", opts.dashboard.formats or {}, {
      icon = function(item) return { item.icon, width = 2, hl = "header" } end,
      key = { "[%s]", hl = "header" },
      desc = { "%s", hl = "header" },
    })

    opts.dashboard.sections = {
      { section = "header", padding = 4 },
      { section = "keys", gap = 1, padding = 3 },
      { section = "startup" },
    }

    return opts
  end,
}
