-- Variables
local browser = "librewolf"
local terminal = "kitty"
local chromium = "chromium --disable-features=ExtensionManifestV2Unsupported,ExtensionManifestV2Disabled"
local file_manager = "thunar"
local screenshot = "$HOME/.config/scripts/screenshot.sh"
local music = "spotify-launcher"
local audio = "pavucontrol"
local wallpaper = "waypaper"


-- Affected by variables
hl.bind("SUPER + Q", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + N", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + C", hl.dsp.exec_cmd(chromium))
hl.bind("SUPER + E", hl.dsp.exec_cmd(file_manager))
hl.bind("SUPER + S", hl.dsp.exec_cmd(screenshot))
hl.bind("SUPER + M", hl.dsp.exec_cmd(music))
hl.bind("SUPER + A", hl.dsp.exec_cmd(audio))
hl.bind("SUPER + A", hl.dsp.exec_cmd(audio))
hl.bind("SUPER + W", hl.dsp.exec_cmd(wallpaper))
hl.bind("CTRL + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))


-- Static
hl.bind("SUPER + D", hl.dsp.exec_cmd("discord"))
hl.bind("SUPER + F", function() hl.dispatch(hl.dsp.window.fullscreen()) end)
hl.bind("ALT + Q", hl.dsp.exec_cmd("killactive"))
local closeWindowBind = hl.bind("ALT + Q", hl.dsp.window.close())


-- Workspaces
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind("ALT + " .. key, hl.dsp.window.move({ workspace = i }))
end


-- Switch focus
hl.bind("SUPER + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())    -- Change focus to another window
end)
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))


-- Drag
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })    -- ALT + LMB: Move a window by dragging more than 10px.


-- Screen brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +5%"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))


-- Volume and Media Control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"), { repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pamixer --default-source -t"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"))
