-- Values from GitHub's published Dark theme (@primer/primitives, dark.css), because the plugin's
-- palette lags behind it. Translucent colors are blended onto the #0d1117 background.
return {
  { "LazyVim/LazyVim", opts = { colorscheme = "github_dark_default" } },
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
        palettes = {
          github_dark_default = {
            fg = { default = "#f0f6fc", muted = "#9198a1", subtle = "#656c76" },
            border = { default = "#3d444d", muted = "#2f353d" },
            accent = { fg = "#4493f8" },
            done = { fg = "#ab7df8" },
            -- ANSI colors, also used by :terminal.
            magenta = { base = "#be8fff" },
            cyan = { base = "#39c5cf", bright = "#56d4dd" },
            white = { base = "#f0f6fc", bright = "#ffffff" },
          },
        },
        specs = {
          github_dark_default = {
            bg0 = "#010409", -- floats and popups
            bg3 = "#1f232a", -- cursor line
            fg0 = "#9198a1", -- line numbers
            fg3 = "#9198a1", -- folds and signs
            sel0 = "#1e4273", -- visual selection
            sel2 = "#5c471b", -- search
            syntax = { comment = "#9198a1" },
            diff = {
              add = "#12261e",
              delete = "#25181c",
              change = "#272215",
              -- One group covers both sides of a diff, so use GitHub's added-word green.
              text = "#1a4a29",
            },
          },
        },
      })
    end,
  },
}
