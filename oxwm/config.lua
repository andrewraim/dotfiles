---@meta
-------------------------------------------------------------------------------
-- OXWM Configuration File
-------------------------------------------------------------------------------
-- This is the default configuration for OXWM, a dynamic window manager.
-- Edit this file and reload with Mod+Shift+R (no compilation needed)
--
-- For more information about configuring OXWM, see the documentation.
-- The Lua Language Server provides autocomplete and type checking.
-------------------------------------------------------------------------------

local machine = require("machine")

---Load type definitions for LSP
---@module 'oxwm'

-------------------------------------------------------------------------------
-- Variables
-------------------------------------------------------------------------------
-- Define your variables here for easy customization throughout the config.
-- This makes it simple to change keybindings, colors, and settings in one place.

-- local lpath = os.getenv("HOME") .. "/.local/bin/"
local lpath = ""
local modkey = "Mod4"
local terminal = lpath .. "st"

-- Color palette - customize these to match your theme
-- Alternatively you can import other files in here, such as
-- local colors = require("colors.lua") and make colors.lua a file
-- in the ~/.config/oxwm directory
local colors = {
	red = "#f7768e",
	cyan = "#0db9d7",
	green = "#9ece6a",
	lavender = "#a9b1d6",
	light_blue = "#7aa2f7",
	grey = "#bbbbbb",
	blue = "#6dade3",
	purple = "#ad8ee6",
	-- My Colors
	grey1 = "#222222",
	grey2 = "#444444",
	grey3 = "#bbbbbb",
	grey4 = "#eeeeee",
	mild_blue = "#0088ff",
	dark_blue = "#0e0d42",
	black = "#000000",
	yellow = "#ffff00",
}
colors.bg = colors.grey1
colors.fg = colors.grey3
colors.occ = colors.mild_blue
colors.sel = colors.mild_blue
colors.sep = colors.grey2

-- Workspace tags - can be numbers, names, or icons (requires a Nerd Font)
-- The number of tags is deduced from the size of this table (up to a max of 12).
-- The default is 9. To use more, add entries here and uncomment the matching
-- keybinds for tags 10-12 further down in this file.
-- local tags = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }
local tags = { "", "", "", "", "󰧮", "6", "7", "8", "9" };

-- Font for the status bar (use "fc-list" to see available fonts)
local bar_font = "JetBrainsMono Nerd Font Propo:style=Medium:size=12"

local function sep()
	return oxwm.bar.block.static({
		text = "│",
		interval = 999999999,
		color = colors.sep,
		underline = false,
	})
end

-- Define your blocks
-- Similar to widgets in qtile, or dwmblocks
local blocks = {
	--[[
	-- This takes a second to update, and it needs another script to run to set
	-- the property.
	oxwm.bar.block.shell({
		format = " {}",
		command = "xprop -root -notype | sed -n -r 's/WM_NAME = \"(.*)\"/\\1/p'",
		interval = 1,
		color = colors.grey,
		underline = false,
	}),
	sep(),
	--]]
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status windows",
		interval = 2,
		color = colors.grey,
		underline = false,
		click = { command = lpath .. "rofi-menu windows" },
	}),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status tmux",
		interval = 2,
		color = colors.grey,
		underline = false,
		click = { command = lpath .. "rofi-menu tmux-sessions" },
	}),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status docker",
		interval = 10,
		color = colors.grey,
		underline = false,
	}),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status virt",
		interval = 10,
		color = colors.grey,
		underline = false,
	}),
	sep(),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status bluetooth",
		interval = 5,
		color = colors.grey,
		underline = false,
		click = { command = "blueman-manager" },
	}),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status network",
		interval = 5,
		color = colors.grey,
		underline = false,
		click = { command = lpath .. "wm-popup network" },
	}),
	sep(),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status volume",
		interval = 1,
		color = colors.grey,
		underline = false,
		click = "pavucontrol-qt",
	}),
	oxwm.bar.block.battery({
		format = "󱊣 {}",
		charging = "󱊦 {}",
		discharging = "󱊣 {}",
		full = "󰁹 {}",
		interval = 30,
		color = colors.grey,
		underline = false,
		click = { command = lpath .. "wm-popup battery" },
	}),
	oxwm.bar.block.shell({
		format = "{}",
		command = lpath .. "wm-status monitor",
		interval = 1,
		color = colors.grey,
		underline = false,
		click = { command = "arandr" },
	}),
	sep(),
	oxwm.bar.block.datetime({
		format = "{}",
		date_format = "%a %m/%d %H:%M",
		interval = 1,
		color = colors.grey,
		underline = false,
	}),
	oxwm.bar.block.shell({
		format = "",
		command = "",
		interval = 999999999,
		color = colors.grey,
		underline = false,
		click = { command = lpath .. "wm-popup fetch" },
	}),
	oxwm.bar.block.systray({
		color = colors.fg,
	}),
};

-------------------------------------------------------------------------------
-- Basic Settings
-------------------------------------------------------------------------------
oxwm.set_terminal(terminal)
oxwm.set_modkey(modkey) -- This is for Mod + mouse binds, such as drag/resize
oxwm.set_tags(tags)

-- Set default layout (tiling by default)
oxwm.set_layout("scrolling")

-------------------------------------------------------------------------------
-- Layouts
-------------------------------------------------------------------------------
-- Set custom symbols for layouts (displayed in the status bar)
-- Available layouts: "tiling", "normie" (floating), "grid", "monocle", "tabbed", "dwindle"
oxwm.set_layout_symbol("tiling", "[T]")
oxwm.set_layout_symbol("normie", "[F]")
oxwm.set_layout_symbol("tabbed", "[=]")
oxwm.set_layout_symbol("scrolling", "[S]")
oxwm.set_layout_symbol("monocle", "O")
oxwm.set_layout_symbol("dwindle", "[\\]")

-- Example: bind dwindle (fibonacci) layout
-- oxwm.key.bind({ modkey }, "R", oxwm.layout.set("dwindle"))

-- Set default layout of specific tag (tag_index, layout_name)
-- Unset value uses oxwm.set_layout value
-- oxwm.set_tag_layout(1, "grid")

-- Scrolling layout: windows sit side by side in an infinite strip (like niri)
-- Widths at or below 1 are a proportion of the screen, larger values are pixels
oxwm.scroll.set_default_width(0.5)
oxwm.scroll.set_width_presets({ 1/3, 1/2, 1 })
-- Three-finger touchpad swipes scroll the strip and snap to the nearest window
-- Off by default. Uncomment this to enable trackpad gestures
-- (needs libinput at build time and read access to /dev/input, usually the "input" group)
-- oxwm.scroll.set_gesture_enabled(true)
-- oxwm.scroll.set_gesture_fingers(3)
-- oxwm.scroll.set_gesture_speed(2.0)
-- oxwm.scroll.set_gesture_natural(false)
-- Minimap of the strip in the bar (one box per window, focused highlighted)
-- oxwm.scroll.set_indicator(true)
-- oxwm.scroll.set_indicator_width(0) -- pixels, 0 = 4x bar height

-- Set the default attach method, similar to the patches from dwm
-- Available methods: "aside" (default), "top", "bottom", "above", "below"
-- For example "above" makes new clients appear above the currently selected one
oxwm.set_attach_method("below")

-------------------------------------------------------------------------------
-- Appearance
-------------------------------------------------------------------------------
-- Border configuration
oxwm.border.set_width(3)
oxwm.border.set_focused_color(colors.sel)
oxwm.border.set_unfocused_color(colors.grey)

-- Where floating windows spawn
oxwm.set_floating_position("center")

-- Gaps
-- Smart Enabled = No border if 1 window
-- Inner gaps (horizontal, vertical) in pixels
-- Outer gaps (horizontal, vertical) in pixels
oxwm.gaps.set_smart(true)
oxwm.gaps.set_inner(5, 5)
oxwm.gaps.set_outer(5, 5)

-------------------------------------------------------------------------------
-- Window Rules
-------------------------------------------------------------------------------
-- For some reason, the tags in these rules seem to be interpreted as 1-based.

-- These windows should float by default
oxwm.rule.add({ instance = "gimp", floating = true })
oxwm.rule.add({ instance = "arandr", floating = true })
oxwm.rule.add({ instance = "yad", floating = true })
oxwm.rule.add({ instance = "blueman-manager", floating = true })
oxwm.rule.add({ instance = "qalculate-qt", floating = true })
oxwm.rule.add({ instance = "system-config-printer", floating = true })

-- These should be placed on specific tags
oxwm.rule.add({ instance = "chromium", tag = 1, width = 1 })
oxwm.rule.add({ instance = "rstudio", tag = 3, width = 1 })
oxwm.rule.add({ instance = "texstudio", tag = 4, width = 0.5 })
oxwm.rule.add({ instance = "qpdfview", tag = 5, width = 1 })

-- To find window properties, use xprop and click on the window
-- WM_CLASS(STRING) shows both instance and class (instance, class)

-------------------------------------------------------------------------------
-- Status Bar Configuration
-------------------------------------------------------------------------------
-- Font configuration
oxwm.bar.set_font(bar_font)

-- Set your blocks here (defined above)
oxwm.bar.set_blocks(blocks)

-- Bar color schemes (for workspace tag display)
-- Parameters: foreground, background, border

-- Tag colors for: Unoccupied, Occupied, Currently selected, and Urgent
-- (windows requesting attention)
oxwm.bar.set_scheme_normal(colors.fg, colors.bg, colors.fg)
oxwm.bar.set_scheme_occupied(colors.occ, colors.bg, colors.occ)
oxwm.bar.set_scheme_selected(colors.sel, colors.bg, colors.sel)
oxwm.bar.set_scheme_urgent(colors.red, colors.bg, colors.red)

-- Hide tags that have no windows and are not selected
-- oxwm.bar.set_hide_vacant_tags(true)

-------------------------------------------------------------------------------
-- Keybindings
-------------------------------------------------------------------------------

-- Basic window management
oxwm.key.bind({ modkey }, "Return", oxwm.spawn_terminal())
oxwm.key.bind({ modkey, "Shift" }, "Q", oxwm.client.kill())
oxwm.key.bind({ modkey, "Shift" }, "R", oxwm.restart())

-- Copy screenshot to clipboard
oxwm.key.bind({ modkey }, "S",
	oxwm.spawn("maim -s ~/maim-$(date +%Y-%m-%d-%H-%M-%S-%N).png"))
oxwm.key.bind({ modkey, "Shift" }, "S",
	oxwm.spawn("maim -s | xclip -selection clipboard -t image/png"))

-- Copy date to clipboard
oxwm.key.bind({ modkey }, "T",
	oxwm.spawn("date '+%Y-%m-%d' | tr -d '\n' | xclip -selection clipboard"))

-- Launcher commands
oxwm.key.bind({ modkey }, "P", oxwm.spawn({ "arandr" }))
oxwm.key.bind({ "Control", "Mod1" }, "Delete", oxwm.spawn({ lpath .. "rofi-menu lock" }))
oxwm.key.bind({ modkey }, "Space", oxwm.spawn({ lpath .. "rofi-menu main" }))
oxwm.key.bind({ modkey }, "Slash", oxwm.spawn({ lpath .. "rofi-menu files" }))
oxwm.key.bind({ modkey }, "backslash", oxwm.spawn({ lpath .. "rofi-menu apps" }))
oxwm.key.bind({ modkey }, "G", oxwm.spawn({ lpath .. "rofi-menu git" }))
oxwm.key.bind({ modkey, "Shift" }, "G", oxwm.spawn({ lpath .. "rofi-menu git-tmux" }))
oxwm.key.bind({ modkey }, "Tab", oxwm.spawn({ lpath .. "rofi-menu windows" }))
oxwm.key.bind({ modkey }, "semicolon", oxwm.spawn({ lpath .. "rofi-menu ssh" }))
oxwm.key.bind({ modkey, "Shift" }, "semicolon", oxwm.spawn({ lpath .. "rofi-menu ssh-add" }))
oxwm.key.bind({ modkey, "Shift" }, "backslash", oxwm.spawn({ lpath .. "rofi-menu run" }))
oxwm.key.bind({ modkey }, "apostrophe", oxwm.spawn({ lpath .. "rofi-menu tmux-sessions" }))

-- Keybind overlay - Shows important keybindings on screen
oxwm.key.bind({ modkey, "Shift" }, "Slash", oxwm.show_keybinds())

-- Window state toggles
oxwm.key.bind({ modkey }, "M", oxwm.client.toggle_fullscreen())
oxwm.key.bind({ modkey }, "comma", oxwm.client.toggle_floating())

-- Scrolling layout controls
oxwm.key.bind({ modkey }, "Up", oxwm.layout.scroll_left())
oxwm.key.bind({ modkey }, "Down", oxwm.layout.scroll_right())
-- oxwm.key.bind({ modkey }, "bracketright", oxwm.layout.cycle_width(1))
-- oxwm.key.bind({ modkey }, "bracketleft", oxwm.layout.cycle_width(-1))
oxwm.key.bind({ modkey }, "bracketleft", oxwm.layout.set_width(0.5))
oxwm.key.bind({ modkey }, "bracketright", oxwm.layout.set_width(1))
-- In the scrolling layout set_master_factor resizes the focused window instead

-- Master area controls (tiling layout)

-- Decrease/Increase master area width
oxwm.key.bind({ modkey }, "H", oxwm.set_master_factor(-50))
oxwm.key.bind({ modkey }, "L", oxwm.set_master_factor(50))
-- Enable tiled resize mode: Mod+RMB drag adjusts mfact instead of floating
-- oxwm.tiled_resize_mode(true)
-- Increment/Decrement number of master windows
oxwm.key.bind({ modkey }, "K", oxwm.inc_num_master(1))
oxwm.key.bind({ modkey }, "J", oxwm.inc_num_master(-1))

-- Gaps and bar toggle
-- oxwm.key.bind({ modkey }, "A", oxwm.toggle_gaps())
-- oxwm.key.bind({ modkey }, "B", oxwm.toggle_bar())

-- Window movement (swap position in stack)
oxwm.key.bind({ modkey, "Shift" }, "Up", oxwm.client.move_stack(-1))
oxwm.key.bind({ modkey, "Shift" }, "Down", oxwm.client.move_stack(1))

-- Multi-monitor support

-- Focus next/previous Monitors
-- oxwm.key.bind({ modkey }, "Comma", oxwm.monitor.focus(-1))
-- oxwm.key.bind({ modkey }, "Period", oxwm.monitor.focus(1))
-- Move window to next/previous Monitors
-- oxwm.key.bind({ modkey, "Shift" }, "Comma", oxwm.monitor.tag(-1))
-- oxwm.key.bind({ modkey, "Shift" }, "Period", oxwm.monitor.tag(1))

-- Warp the cursor to the focused monitor when switching monitors
-- oxwm.monitor.warp_cursor(true)
-- Warp the cursor along when sending a window to another monitor
-- oxwm.monitor.warp_cursor_on_send(true)

-- Workspace (tag) navigation
oxwm.key.bind({ modkey }, "1", oxwm.tag.view(0))
oxwm.key.bind({ modkey }, "2", oxwm.tag.view(1))
oxwm.key.bind({ modkey }, "3", oxwm.tag.view(2))
oxwm.key.bind({ modkey }, "4", oxwm.tag.view(3))
oxwm.key.bind({ modkey }, "5", oxwm.tag.view(4))
oxwm.key.bind({ modkey }, "6", oxwm.tag.view(5))
oxwm.key.bind({ modkey }, "7", oxwm.tag.view(6))
oxwm.key.bind({ modkey }, "8", oxwm.tag.view(7))
oxwm.key.bind({ modkey }, "9", oxwm.tag.view(8))

-- Move focused window to workspace N
oxwm.key.bind({ modkey, "Shift" }, "1", oxwm.tag.move_to(0))
oxwm.key.bind({ modkey, "Shift" }, "2", oxwm.tag.move_to(1))
oxwm.key.bind({ modkey, "Shift" }, "3", oxwm.tag.move_to(2))
oxwm.key.bind({ modkey, "Shift" }, "4", oxwm.tag.move_to(3))
oxwm.key.bind({ modkey, "Shift" }, "5", oxwm.tag.move_to(4))
oxwm.key.bind({ modkey, "Shift" }, "6", oxwm.tag.move_to(5))
oxwm.key.bind({ modkey, "Shift" }, "7", oxwm.tag.move_to(6))
oxwm.key.bind({ modkey, "Shift" }, "8", oxwm.tag.move_to(7))
oxwm.key.bind({ modkey, "Shift" }, "9", oxwm.tag.move_to(8))

-- Combo view (view multiple tags at once) {argos_nothing}
-- Example: Mod+Ctrl+2 while on tag 1 will show BOTH tags 1 and 2
oxwm.key.bind({ modkey, "Control" }, "1", oxwm.tag.toggleview(0))
oxwm.key.bind({ modkey, "Control" }, "2", oxwm.tag.toggleview(1))
oxwm.key.bind({ modkey, "Control" }, "3", oxwm.tag.toggleview(2))
oxwm.key.bind({ modkey, "Control" }, "4", oxwm.tag.toggleview(3))
oxwm.key.bind({ modkey, "Control" }, "5", oxwm.tag.toggleview(4))
oxwm.key.bind({ modkey, "Control" }, "6", oxwm.tag.toggleview(5))
oxwm.key.bind({ modkey, "Control" }, "7", oxwm.tag.toggleview(6))
oxwm.key.bind({ modkey, "Control" }, "8", oxwm.tag.toggleview(7))
oxwm.key.bind({ modkey, "Control" }, "9", oxwm.tag.toggleview(8))

-- Multi tag (window on multiple tags)
-- Example: Mod+Ctrl+Shift+2 puts focused window on BOTH current tag and tag 2
oxwm.key.bind({ modkey, "Control", "Shift" }, "1", oxwm.tag.toggletag(0))
oxwm.key.bind({ modkey, "Control", "Shift" }, "2", oxwm.tag.toggletag(1))
oxwm.key.bind({ modkey, "Control", "Shift" }, "3", oxwm.tag.toggletag(2))
oxwm.key.bind({ modkey, "Control", "Shift" }, "4", oxwm.tag.toggletag(3))
oxwm.key.bind({ modkey, "Control", "Shift" }, "5", oxwm.tag.toggletag(4))
oxwm.key.bind({ modkey, "Control", "Shift" }, "6", oxwm.tag.toggletag(5))
oxwm.key.bind({ modkey, "Control", "Shift" }, "7", oxwm.tag.toggletag(6))
oxwm.key.bind({ modkey, "Control", "Shift" }, "8", oxwm.tag.toggletag(7))
oxwm.key.bind({ modkey, "Control", "Shift" }, "9", oxwm.tag.toggletag(8))

-- Use cursors to view prev and next tags.
-- Note: Move to next/previous appears not to be implemented. But it might not
-- be that big of a deal.
oxwm.key.bind({ modkey }, "Left", oxwm.tag.view_previous())
oxwm.key.bind({ modkey }, "Right", oxwm.tag.view_next())

-- Multimedia keys

-- Volume (PipeWire / wpctl)
oxwm.key.bind({}, "XF86AudioRaiseVolume",
	oxwm.spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%+"))
oxwm.key.bind({}, "XF86AudioLowerVolume",
	oxwm.spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 1%-"))
oxwm.key.bind({}, "XF86AudioMute",
	oxwm.spawn("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))

-- Playback (playerctl)
oxwm.key.bind({}, "XF86AudioPlay", oxwm.spawn("playerctl play-pause"))
oxwm.key.bind({}, "XF86AudioStop", oxwm.spawn("playerctl play-pause"))
oxwm.key.bind({}, "XF86AudioNext", oxwm.spawn("playerctl next"))
oxwm.key.bind({}, "XF86AudioPrev", oxwm.spawn("playerctl previous"))

-- Screen brightness (brightnessctl)
oxwm.key.bind({}, "XF86MonBrightnessUp", oxwm.spawn("brightnessctl set +1%"))
oxwm.key.bind({}, "XF86MonBrightnessDown", oxwm.spawn("brightnessctl set 1%-"))

-- Applications
oxwm.key.bind({}, "XF86WWW", oxwm.spawn("chromium"))
oxwm.key.bind({}, "XF86Calculator", oxwm.spawn("qalculate-qt"))
oxwm.key.bind({}, "XF86Search", oxwm.spawn({ lpath .. "rofi-menu apps" }))

-------------------------------------------------------------------------------
-- Advanced: Keychords
-------------------------------------------------------------------------------
-- Keychords allow you to bind multiple-key sequences (like Emacs or Vim)
-- Format: {{modifiers}, key1}, {{modifiers}, key2}, ...
-- Example: Press Mod4+Space, then release and press T to spawn a terminal
oxwm.key.chord({
	{ { modkey }, "Space" },
	{ {},		 "T" }
}, oxwm.spawn_terminal())

-------------------------------------------------------------------------------
-- Autostart
-------------------------------------------------------------------------------
-- oxwm.autostart("picom")
-- oxwm.autostart("redshift")
-- oxwm.autostart(os.getenv("HOME") .. "/.fehbg")

