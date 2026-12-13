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

      -- Let the terminal background (kitty/ghostty #15141b) show through so nvim matches it.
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
        end,
      })
    end,
  },
}
