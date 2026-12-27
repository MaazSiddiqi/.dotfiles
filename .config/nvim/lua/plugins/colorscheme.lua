return {
  {
    "ellisonleao/gruvbox.nvim",
    opts = {
      transparent_mode = true,
      -- transparent_mode leaves these solid
      overrides = {
        StatusLine = { bg = "NONE" },
        StatusLineNC = { bg = "NONE" },
        TabLineFill = { bg = "NONE" },
        WinBar = { bg = "NONE" },
        WinBarNC = { bg = "NONE" },
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "gruvbox",
    },
  },
  {
    -- clear the middle of the status line; keep the coloured mode and branch blocks
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      local theme = vim.deepcopy(require("lualine.themes.gruvbox"))
      local fg = theme.normal.c.fg -- some modes use dark text, unreadable without a background
      for _, mode in pairs(theme) do
        mode.c = { fg = fg, bg = "NONE" }
      end
      opts.options.theme = theme
      opts.sections.lualine_z = {} -- no clock
    end,
  },
}
