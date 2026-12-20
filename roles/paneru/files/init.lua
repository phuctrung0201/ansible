-- Paneru settings — managed by Ansible (roles/paneru/files/init.lua).
-- This script replaces paneru.toml entirely.

paneru.setup({
	options = {
		focus_follows_mouse = false,
		mouse_follows_focus = false,
		preset_column_widths = { 0.3, 0.5, 0.7, 1.0 },
		animation_speed = 20.0,
	},

	padding = { top = 4, bottom = 4, left = 4, right = 4 },

	-- Inner gaps: each window gets 4px per side, so 8px between neighbours.
	windows = {
		gaps = { title = ".*", horizontal_padding = 2, vertical_padding = 2 },
	},

	decorations = {
		menu = { enabled = false },
		-- Active-window border in the Aura accent (replaces JankyBorders).
		active = { border = { enabled = true, color = "#a277ff", width = 2.0, radius = "auto" } },
	},

	bindings = {
		["window focus west"] = "alt - leftarrow",
		["window focus east"] = "alt - rightarrow",
		["window focus north"] = "alt - uparrow",
		["window focus south"] = "alt - downarrow",

		["window swap west"] = "alt + shift - leftarrow",
		["window swap east"] = "alt + shift - rightarrow",
		["window swap north"] = "alt + shift - uparrow",
		["window swap south"] = "alt + shift - downarrow",

		["window resize"] = "alt - period",
		["window shrink"] = "alt - comma",

		["window balance"] = "alt - slash",
		["window equalize"] = "alt + shift - slash",

		["window stack"] = "alt + shift - comma",
		["window unstack"] = "alt + shift - period",

		["overview"] = "alt - tab",
		["window manage"] = "alt + shift - tab",

		["quit"] = "alt - q",
	},
})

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
