-- Application overrides loaded after hyprland/variables.lua.
terminal = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'warp-terminal' 'kitty -1' 'foot' 'alacritty' 'wezterm' 'konsole' 'kgx' 'uxterm' 'xterm'"
fileManager = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'nautilus --new-window' 'dolphin' 'nemo' 'thunar' 'kitty -1 fish -c yazi'"
browser = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'zen-browser' 'firefox' 'google-chrome-stable' 'brave' 'chromium' 'microsoft-edge-stable' 'opera' 'librewolf'"
codeEditor = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'code' 'codium' 'zed' 'zedit' 'zeditor' 'windsurf' 'antigravity' 'cursor' 'kate' 'gnome-text-editor' 'emacs' 'command -v nvim && kitty -1 nvim' 'command -v micro && kitty -1 micro'"
officeSoftware = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'libreoffice' 'onlyoffice-desktopeditors' 'wps'"
textEditor = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'gnome-text-editor' 'kate' 'emacs'"
taskManager = "~/.config/hypr/hyprland/scripts/launch_first_available.sh 'resources' 'gnome-system-monitor' 'plasma-systemmonitor --page-name Processes' 'command -v btop && kitty -1 fish -c btop'"
