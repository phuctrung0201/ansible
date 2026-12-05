return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- Turn off the right side of the status bar.
    opts.sections.lualine_x = {}
    opts.sections.lualine_y = {}
    opts.sections.lualine_z = {}
  end,
}
