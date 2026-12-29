-- LazyVim's `auto` theme picks up the lualine theme shipped with github-theme.
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- Trim the right side of the status bar, but keep LazyVim's lualine_x entries 2-4
    -- (noice command + mode, which show macro recording, and dap status). Dropped: the
    -- profiler status, lazy updates and git diff counts.
    opts.sections.lualine_x = vim.list_slice(opts.sections.lualine_x, 2, 4)
    opts.sections.lualine_y = {}
    opts.sections.lualine_z = {}
  end,
}
