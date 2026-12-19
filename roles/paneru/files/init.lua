-- Paneru settings — managed by Ansible (roles/paneru/files/init.lua).
-- This script replaces paneru.toml entirely.

paneru.setup {
  options = {
    focus_follows_mouse = false,
    mouse_follows_focus = false,
    preset_column_widths = { 0.3, 0.5, 0.7, 1.0 },
    animation_speed = 20.0,
  },

  padding = { top = 8, bottom = 8, left = 8, right = 8 },

  -- Inner gaps: each window gets 4px per side, so 8px between neighbours.
  windows = {
    gaps = { title = ".*", horizontal_padding = 4, vertical_padding = 4 },
  },

  decorations = {
    menu = { enabled = false },
    -- Active-window border in the Aura accent (replaces JankyBorders).
    active = { border = { enabled = true, color = "#a277ff", width = 2.0, radius = "auto" } },
  },

  bindings = {
    ["window focus west"] = "alt - h",
    ["window focus east"] = "alt - l",
    ["window focus north"] = "alt - k",
    ["window focus south"] = "alt - j",

    ["window swap west"] = "alt + shift - h",
    ["window swap east"] = "alt + shift - l",
    ["window swap north"] = "alt + shift - k",
    ["window swap south"] = "alt + shift - j",

    ["window resize"] = "alt - semicolon",
    ["window shrink"] = "alt + shift - semicolon",

    ["window balance"] = "alt - quote",
    ["window equalize"] = "alt + shift - quote",

    ["window stack"] = "alt - grave",
    ["window unstack"] = "alt + shift - grave",

    ["overview"] = "alt - tab",
    ["window manage"] = "alt + shift - tab",

    ["quit"] = "alt - q",
  },
}

-- Use the macOS Spaces only: fold any extra virtual workspace row into row 1.
-- Unplugging a display leaves its windows in a separate virtual row on the
-- remaining display; this pulls them back into the main strip.
local function merge_workspaces(_, ws)
  local changed = false
  for _, window in ipairs(ws:windows()) do
    local n = ws:workspace_of(window.id)
    if n and n > 1 then
      ws = ws:shift(window.id, 1)
      changed = true
    end
  end
  if changed then
    return ws
  end
end

-- display_changed fires after Paneru has regrouped the moved windows.
paneru.on("display_changed", merge_workspaces)
paneru.on("space_destroyed", merge_workspaces)
