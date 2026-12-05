--[[ PROGRAMS ]]
--

-- Terminals
local first_terminal = "kitty"

-- FF Managers
local first_ffmanager = "kitty -o confirm_os_window_close=0 -e yazi"

-- App Launcher
local menu =
	"kitty --class=kitty-popup -o confirm_os_window_close=0 -e $HOME/.config/waybar/scripts/fzf_apps-launcher.sh"

-- Browser
local first_browser = "firefox"
local second_browser = "brave-origin"

-- IDE
local first_ide = "kitty -o confirm_os_window_close=0 -e nvim"
local second_ide = "vscodium"

-- Utilities
local set_vol =
	"kitty --class=kitty-popup -o confirm_os_window_close=0 -o 'map esc close_os_window' -e $HOME/.config/waybar/scripts/setvol.sh"
local un_mute = "$HOME/.config/waybar/scripts/un-mute_toggle.sh"
local set_bright =
	"kitty --class=kitty-popup -o confirm_os_window_close=0 -o 'map esc close_os_window' -e $HOME/.config/waybar/scripts/setbright.sh"
local set_bright_ex =
	"kitty --class=kitty-popup -o confirm_os_window_close=0 -o 'map esc close_os_window' -e $HOME/.config/waybar/scripts/setbrightEX.sh"
local un_dim = "$HOME/.config/waybar/scripts/un-dim_toggle.sh"
local power_menu =
	"kitty --class=kitty-popup -o confirm_os_window_close=0 -o 'map esc close_os_window' -e $HOME/.config/waybar/scripts/power_actions.sh"

-- Cava
local cava = "kitty -o confirm_os_window_close=0 -e cava"

-- eDP
local toggle_eDP = "$HOME/.config/waybar/scripts/eDP.sh"

--[[ KEYBINDINGS ]]
--

-- MODS
local mainMod = "SUPER"
local altMod = "ALT"

-- Terminals
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(first_terminal))

-- Close Window
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- Cava
hl.bind(altMod .. " + C", hl.dsp.exec_cmd(cava))

-- eDP
hl.bind(mainMod .. "+ E", hl.dsp.exec_cmd(toggle_eDP))

-- closeWindowBind:set_enabled(false)
--hl.bind(mainMod .. " + P",hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- FF Managers
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(first_ffmanager))

-- Float Toggle
hl.bind(mainMod .. " + X", hl.dsp.window.float({ action = "toggle" }))

-- Apps Launcher
hl.bind(mainMod .. " +" .. "HOME", hl.dsp.exec_cmd(menu))

-- Browser
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(first_browser))
hl.bind(altMod .. " + A", hl.dsp.exec_cmd(second_browser))

-- IDEs
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(first_ide))
hl.bind(altMod .. " + F", hl.dsp.exec_cmd(second_ide))

-- Utils
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(set_vol))
hl.bind(altMod .. " + V", hl.dsp.exec_cmd(un_mute))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(set_bright))
hl.bind(mainMod .. "+" .. altMod .. "+ B", hl.dsp.exec_cmd(set_bright_ex))
hl.bind(altMod .. " + B", hl.dsp.exec_cmd(un_dim))
hl.bind(altMod .. "+" .. "HOME", hl.dsp.exec_cmd(power_menu))

-- ScreenShots
hl.bind(
	"SUPER + Print",
	hl.dsp.exec_cmd(
		[[bash -c 'grim "$HOME/Pictures/ScreenShots/$(date +"%a, %d %-m, %y @ %I:%M%p" | sed "s/Thu,/Thurs,/").png"']]
	)
)

-- Unknown
hl.bind(mainMod .. " + K", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move focus with Mod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Move Focus & move window to specific workspace
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(altMod .. " + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with Mod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with Mod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
