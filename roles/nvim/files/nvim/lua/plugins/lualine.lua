-- Aura lualine theme. The `auto` theme derives colors from StatusLine, which is made
-- transparent in colorscheme.lua, so lualine would resolve it to black. Be explicit.
local aura = {
  bg = "#15141b", -- terminal background
  surface = "#3d375e",
  text = "#edecee",
  gray = "#6d6d6d",
  purple = "#a277ff",
  green = "#61ffca",
  pink = "#f694ff",
  orange = "#ffca85",
  red = "#ff6767",
}

local function mode(color)
  return {
    a = { fg = aura.bg, bg = color, gui = "bold" },
    b = { fg = aura.text, bg = aura.surface },
    c = { fg = aura.text, bg = aura.bg },
  }
end

local theme = {
  normal = mode(aura.purple),
  insert = mode(aura.green),
  visual = mode(aura.pink),
  replace = mode(aura.red),
  command = mode(aura.orange),
  terminal = mode(aura.green),
  inactive = {
    a = { fg = aura.gray, bg = aura.bg },
    b = { fg = aura.gray, bg = aura.bg },
    c = { fg = aura.gray, bg = aura.bg },
  },
}

return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.options = opts.options or {}
    opts.options.theme = theme
    -- Trim the right side of the status bar, but keep LazyVim's lualine_x entries 2-4
    -- (noice command + mode, which show macro recording, and dap status). Dropped: the
    -- profiler status, lazy updates and git diff counts.
    opts.sections.lualine_x = vim.list_slice(opts.sections.lualine_x, 2, 4)
    opts.sections.lualine_y = {}
    opts.sections.lualine_z = {}
  end,
}
