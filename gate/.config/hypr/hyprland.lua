require("cfg-modules.looknfeel")
require("cfg-modules.animations")

--------------------------------------------------------------------------------
-- ALIASES & HELPERS
--------------------------------------------------------------------------------
local bind = hl.bind
local exec = hl.exec_cmd
local dsp_exec = hl.dsp.exec_cmd
local win = hl.dsp.window
local wkspc = hl.dsp.workspace

local LCK = { locked = true }
local LCK_RPT = { locked = true, repeating = true }

local function bindS(keys, ...)
	return bind("Super + " .. keys, ...)
end

local hypr_shutdown = "command -v hyprshutdown >/dev/null 2>&1 && \z
                      hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"
--------------------------------------------------------------------------------
-- MONITORS
--------------------------------------------------------------------------------
hl.monitor({
	output = "DP-3",
	mode = "preferred",
	position = "0x0",
	scale = 1,
})
hl.monitor({
	output = "DP-2",
	mode = "preferred",
	position = "0x-1080",
	scale = 1,
})
hl.monitor({
	output = "DP-1",
	mode = "preferred",
	position = "-1080x-1080",
	scale = 1,
	transform = 1,
})

--------------------------------------------------------------------------------
-- AUTOSTART
--------------------------------------------------------------------------------
hl.on("hyprland.start", function()
	exec("hyprlock || hyprctl dispatch 'hl.dsp.exit()'")
	exec("sh -c 'while true; do waybar; sleep 1; done'")
	exec("hypridle")
	exec("hyprpaper")
	-- exec("sleep 10 && systemctl --user restart openrgb.service")
end)

--------------------------------------------------------------------------------
-- ENVIRONMENT VARIABLES
--------------------------------------------------------------------------------
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")

--------------------------------------------------------------------------------
-- PERMISSIONS
--------------------------------------------------------------------------------
-- hl.config({ ecosystem = { enforce_permissions = true } })
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")
local hypr_portal = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland"
hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission(hypr_portal, "screencopy", "allow")

--------------------------------------------------------------------------------
-- KEYBINDINGS
--------------------------------------------------------------------------------
bindS("Q", win.close())
bindS("Alt + M", dsp_exec(hypr_shutdown))

bindS("Return", dsp_exec("ghostty"))
bindS("Shift + B", dsp_exec("firefox"))
bindS("Shift + D", dsp_exec("discord"))
bindS("Escape", dsp_exec("~/.local/bin/powermenu"))

bindS("P", win.pseudo())
bindS("E", dsp_exec("dolphin"))
bindS("Space", dsp_exec("rofi -show drun"))
bindS("V", win.float({ action = "toggle" }))
bindS("R", dsp_exec("killall waybar && waybar"))
bindS("T", dsp_exec("killall hyprpaper && hyprpaper"))

bindS("Shift + S", dsp_exec("hyprshot -m region --clipboard-only"))
bind("F12", dsp_exec("grim - | wl-copy"))

-- Move focus
bindS("H", hl.dsp.focus({ direction = "left" }))
bindS("L", hl.dsp.focus({ direction = "right" }))
bindS("K", hl.dsp.focus({ direction = "up" }))
bindS("J", hl.dsp.focus({ direction = "down" }))

-- Audio & video
local vol_up = "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"
bind("XF86AudioRaiseVolume", dsp_exec(vol_up), LCK_RPT)
bindS("Left", dsp_exec(vol_up), LCK_RPT)

local vol_dn = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"
bind("XF86AudioLowerVolume", dsp_exec(vol_dn), LCK_RPT)
bindS("Right", dsp_exec(vol_dn), LCK_RPT)

local mute_mic = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
bind("XF86AudioMicMute", dsp_exec(mute_mic), LCK)

local mute_output = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
bind("XF86AudioMute", dsp_exec(mute_output), LCK)

bind("XF86AudioNext", dsp_exec("playerctl next"), LCK)
bind("XF86AudioPrev", dsp_exec("playerctl previous"), LCK)
bind("XF86AudioPlay", dsp_exec("playerctl play-pause"), LCK)
bind("XF86AudioPause", dsp_exec("playerctl play-pause"), LCK)

local brighter = "brightnessctl -e4 -n2 set 2%+"
bind("XF86MonBrightnessUp", dsp_exec(brighter), LCK_RPT)
bindS("Shift + Up", dsp_exec(brighter), LCK_RPT)

local dimmer = "brightnessctl -e4 -n2 set 2%-"
bind("XF86MonBrightnessDown", dsp_exec(dimmer), LCK_RPT)
bindS("Shift + Down", dsp_exec(dimmer), LCK_RPT)

--------------------------------------------------------------------------------
-- WINDOWS AND WORKSPACES
--------------------------------------------------------------------------------
local inc_sml = 10
local inc_lrg = 20
local U = { x = 0, y = -1, name = "up" }
local L = { x = -1, y = 0, name = "left" }
local D = { x = -0, y = 1, name = "down" }
local R = { x = 1, y = -0, name = "right" }

local function win_resize(cmd, i)
	return win.resize({ x = cmd.x * i, y = cmd.y * i, relative = true }),
		{
			description = "Resize window " .. cmd.name,
			repeating = true,
		}
end

bindS("Shift + h", win_resize(L, inc_lrg))
bindS("Shift + j", win_resize(D, inc_lrg))
bindS("Shift + k", win_resize(U, inc_lrg))
bindS("Shift + l", win_resize(R, inc_lrg))

bindS("Shift + Ctrl + h", win_resize(L, inc_sml))
bindS("Shift + Ctrl + j", win_resize(D, inc_sml))
bindS("Shift + Ctrl + k", win_resize(U, inc_sml))
bindS("Shift + Ctrl + l", win_resize(R, inc_sml))

bindS("Ctrl + j", hl.dsp.layout("togglesplit"))

bindS("mouse:272", win.drag(), { mouse = true })
bindS("mouse:273", win.resize(), { mouse = true })
bindS("mouse_down", hl.dsp.focus({ workspace = "e+1" }))
bindS("mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- workspaces
for i = 1, 10 do
	local key = i % 10 -- modulo 10 maps to key 0
	bindS("" .. key, hl.dsp.focus({ workspace = i }))
	bindS("Shift + " .. key, win.move({ workspace = i }))
end

for i = 1, 5 do -- special workspaces
	local key = i
	bindS("Ctrl + " .. key, wkspc.toggle_special(i))
	bindS(
		"Ctrl + Shift + " .. key,
		win.move({
			workspace = "special:" .. i,
		})
	)
end

bindS("Z", wkspc.toggle_special("magic"))
bindS("Shift + Z", win.move({ workspace = "special:magic" }))

-- window rules
hl.window_rule({ -- Ignore maximize requests from all apps
	name = "suppress-maximize-events",
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({ -- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },
	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "opaque-app",
	match = {
		class = "pocket-pilots",
	},
	opacity = "1.0 override 1.0 override",
	no_blur = true,
})
