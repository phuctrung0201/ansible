-- LazyVim turns blink's ghost text on via vim.g.ai_cmp. Turn it off so only Copilot's
-- inline suggestions (copilot.vim) show up, not two overlapping previews.
return {
  {
    "saghen/blink.cmp",
    opts = {
      completion = { ghost_text = { enabled = false } },
    },
  },
}
