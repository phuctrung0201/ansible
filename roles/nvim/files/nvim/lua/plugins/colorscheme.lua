return {
  { "LazyVim/LazyVim", opts = { colorscheme = "aura-dark" } },
  {
    "daltonmenezes/aura-theme",
    lazy = false,
    priority = 1000,
    -- `init` runs at startup, before LazyVim applies its colorscheme.
    init = function(plugin)
      -- The colorscheme lives in a subfolder of the repo; add it to the runtimepath.
      vim.opt.rtp:append(plugin.dir .. "/packages/neovim")

      -- Aura leaves several UI groups undefined, so nvim's default greys (#4f5258 etc.)
      -- show through. Override them with Aura colors, and let the terminal background
      -- (kitty/ghostty #15141b) show through on the main groups so nvim matches it.
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "aura*",
        callback = function()
          for _, group in ipairs({
            "Normal", "NormalNC", "NormalFloat", "FloatBorder", "FloatTitle",
            "SignColumn", "MsgArea", "EndOfBuffer",
          }) do
            -- nvim_set_hl replaces the group, so merge into the existing highlight to keep fg.
            local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
            hl.bg = "NONE"
            vim.api.nvim_set_hl(0, group, hl)
          end

          local set = vim.api.nvim_set_hl
          set(0, "StatusLine", { fg = "#edecee", bg = "NONE" })
          set(0, "StatusLineNC", { fg = "#6d6d6d", bg = "NONE" })
          set(0, "StatusLineTerm", { fg = "#edecee", bg = "NONE" })
          set(0, "StatusLineTermNC", { fg = "#6d6d6d", bg = "NONE" })
          -- Aura defines Visual as bg #3d375e *with reverse=true*, which swaps the colors
          -- into a bright #edecee bar with dark text (visual selections, picker cursor line).
          set(0, "Visual", { bg = "#3d375e" })
          set(0, "VisualNOS", { bg = "#3d375e" })
          set(0, "ColorColumn", { bg = "#21202e" })
          set(0, "CursorColumn", { bg = "#21202e" })
          set(0, "PmenuShadow", { bg = "#110f18" })
          set(0, "PmenuShadowThrough", { bg = "#110f18" })
        end,
      })
    end,
  },
}
