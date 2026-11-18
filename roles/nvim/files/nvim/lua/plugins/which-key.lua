return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    delay = 0,
    spec = {
      { "<leader>f", group = "Files", icon = { icon = "󰈔", color = "cyan" } },
      { "<leader>c", group = "Code" },
      { "<leader>cf", desc = "Format" },
      { "<leader>d", group = "Database" },
      { "<leader>g", group = "Git" },
      { "<leader>b", group = "Buffers", icon = { icon = "󰓩", color = "blue" } },
      { "<leader>s", group = "Setting", icon = { icon = "󰒓", color = "grey" } },
      { "<leader>w", group = "Wiki", icon = { icon = "󰎚", color = "purple" } },
    },
  },
}
