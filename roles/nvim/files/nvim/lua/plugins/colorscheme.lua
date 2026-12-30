return {
  { "LazyVim/LazyVim", opts = { colorscheme = "github_dark_high_contrast" } },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    -- LazyVim applies the colorscheme itself, so only configure the theme here.
    config = function()
      require("github-theme").setup({
        options = {
          modules = {
            -- Enabled by default, this links Diff* to groups that set fg, which
            -- replaces syntax colors on changed lines. Off keeps them background-only.
            diffchar = false,
          },
        },
        groups = {
          github_dark_high_contrast = {
            -- The default is a solid grey that makes comments unreadable.
            DiffText = { bg = "#533d11" },
          },
        },
      })
    end,
  },
}
