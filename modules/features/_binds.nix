{
  "Mod+Shift+Slash".spawn-sh = "alacritty -T Hotkeys -e less ~/.config/niri/binds.txt"; # Show keybinds
  "Mod+Ctrl+Tab".spawn-sh = "alacritty -T Files -e yazi"; # Files (yazi)

  "Mod+Space".spawn-sh = "noctalia-shell ipc call launcher toggle"; # Application launcher
  "Mod+Tab".focus-column-right = _: { }; # Focus column right
  "Mod+Shift+Tab".focus-column-left = _: { }; # Focus column left
  "Mod+T".spawn-sh = "spawn-terminal"; # Terminal (opens in focused terminal's folder)
  "Mod+Return".spawn-sh = "spawn-terminal"; # Terminal (opens in focused terminal's folder)
  "Mod+B".spawn = "firefox"; # Firefox
  "Mod+Shift+Return".spawn = "firefox"; # Firefox
  "Mod+Shift+M".spawn = "spotify"; # Spotify
  # "Mod+D".spawn = "fuzzel";
  "Mod+S".spawn-sh = "noctalia-shell ipc call settings toggle"; # Settings
  "Mod+Escape".spawn-sh = "noctalia-shell ipc call sessionMenu toggle"; # Session menu
  "Mod+O".toggle-overview = _: { repeat = false; }; # Overview
  "Mod+Q".close-window = _: { repeat = false; }; # Close window

  "Mod+Left".focus-column-or-monitor-left = _: { }; # Focus left
  "Mod+Down".focus-window-down = _: { }; # Focus window down
  "Mod+Up".focus-window-up = _: { }; # Focus window up
  "Mod+Right".focus-column-or-monitor-right = _: { }; # Focus right
  "Mod+H".focus-column-or-monitor-left = _: { }; # Focus left
  "Mod+J".focus-window-down = _: { }; # Focus window down
  "Mod+K".focus-window-up = _: { }; # Focus window up
  "Mod+L".focus-column-or-monitor-right = _: { }; # Focus right

  "Mod+Shift+Left".move-column-left = _: { }; # Move column left
  "Mod+Shift+Down".move-window-down = _: { }; # Move window down
  "Mod+Shift+Up".move-window-up = _: { }; # Move window up
  "Mod+Shift+Right".move-column-right = _: { }; # Move column right
  "Mod+Shift+H".move-column-left = _: { }; # Move column left
  "Mod+Shift+J".move-window-down = _: { }; # Move window down
  "Mod+Shift+K".move-window-up = _: { }; # Move window up
  "Mod+Shift+L".move-column-right = _: { }; # Move column right

  "Mod+Home".focus-column-first = _: { }; # Focus first column
  "Mod+End".focus-column-last = _: { }; # Focus last column
  "Mod+Ctrl+Home".move-column-to-first = _: { }; # Move column to first
  "Mod+Ctrl+End".move-column-to-last = _: { }; # Move column to last

  "Mod+Ctrl+Left".focus-monitor-left = _: { }; # Focus monitor left
  "Mod+Ctrl+Down".focus-monitor-down = _: { }; # Focus monitor down
  "Mod+Ctrl+Up".focus-monitor-up = _: { }; # Focus monitor up
  "Mod+Ctrl+Right".focus-monitor-right = _: { }; # Focus monitor right
  "Mod+Ctrl+H".focus-monitor-left = _: { }; # Focus monitor left
  "Mod+Ctrl+J".focus-monitor-down = _: { }; # Focus monitor down
  "Mod+Ctrl+L".focus-monitor-right = _: { }; # Focus monitor right

  "Mod+Ctrl+Shift+Left".move-column-to-monitor-left = _: { }; # Move column to monitor left
  "Mod+Ctrl+Shift+Down".move-column-to-monitor-down = _: { }; # Move column to monitor down
  "Mod+Ctrl+Shift+Up".move-column-to-monitor-up = _: { }; # Move column to monitor up
  "Mod+Ctrl+Shift+Right".move-column-to-monitor-right = _: { }; # Move column to monitor right
  "Mod+Ctrl+Shift+H".move-column-to-monitor-left = _: { }; # Move column to monitor left
  "Mod+Ctrl+Shift+J".move-column-to-monitor-down = _: { }; # Move column to monitor down
  "Mod+Ctrl+Shift+K".move-column-to-monitor-up = _: { }; # Move column to monitor up
  "Mod+Ctrl+Shift+L".move-column-to-monitor-right = _: { }; # Move column to monitor right

  "Mod+Page_Down".focus-workspace-down = _: { }; # Focus workspace down
  "Mod+Page_Up".focus-workspace-up = _: { }; # Focus workspace up
  "Mod+I".focus-workspace-down = _: { }; # Focus workspace down
  "Mod+U".focus-workspace-up = _: { }; # Focus workspace up
  "Mod+Ctrl+Page_Down".move-column-to-workspace-down = _: { }; # Move column to workspace down
  "Mod+Ctrl+Page_Up".move-column-to-workspace-up = _: { }; # Move column to workspace up
  "Mod+Ctrl+U".move-column-to-workspace-down = _: { }; # Move column to workspace down
  "Mod+Ctrl+I".move-column-to-workspace-up = _: { }; # Move column to workspace up

  "Mod+Shift+Page_Down".move-workspace-down = _: { }; # Move workspace down
  "Mod+Shift+Page_Up".move-workspace-up = _: { }; # Move workspace up
  "Mod+Shift+U".move-workspace-down = _: { }; # Move workspace down
  "Mod+Shift+I".move-workspace-up = _: { }; # Move workspace up

  "Mod+WheelScrollDown" = _: { # Focus workspace down (scroll)
    props.cooldown-ms = 150;
    content.focus-workspace-down = _: { };
  };
  "Mod+WheelScrollUp" = _: { # Focus workspace up (scroll)
    props.cooldown-ms = 150;
    content.focus-workspace-up = _: { };
  };
  "Mod+Ctrl+WheelScrollDown" = _: { # Move column to workspace down (scroll)
    props.cooldown-ms = 150;
    content.move-column-to-workspace-down = _: { };
  };
  "Mod+Ctrl+WheelScrollUp" = _: { # Move column to workspace up (scroll)
    props.cooldown-ms = 150;
    content.move-column-to-workspace-up = _: { };
  };
  "Mod+WheelScrollRight".focus-column-right = _: { }; # Focus column right (scroll)
  "Mod+WheelScrollLeft".focus-column-left = _: { }; # Focus column left (scroll)
  "Mod+Ctrl+WheelScrollRight".move-column-right = _: { }; # Move column right (scroll)
  "Mod+Ctrl+WheelScrollLeft".move-column-left = _: { }; # Move column left (scroll)
  "Mod+Shift+WheelScrollDown".focus-column-right = _: { }; # Focus column right (shift scroll)
  "Mod+Shift+WheelScrollUp".focus-column-left = _: { }; # Focus column left (shift scroll)
  "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = _: { }; # Move column right (ctrl-shift scroll)
  "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = _: { }; # Move column left (ctrl-shift scroll)

  "Mod+1".focus-workspace = 1; # Workspace 1
  "Mod+2".focus-workspace = 2; # Workspace 2
  "Mod+3".focus-workspace = 3; # Workspace 3
  "Mod+4".focus-workspace = 4; # Workspace 4
  "Mod+5".focus-workspace = 5; # Workspace 5
  "Mod+6".focus-workspace = 6; # Workspace 6
  "Mod+7".focus-workspace = 7; # Workspace 7
  "Mod+8".focus-workspace = 8; # Workspace 8
  "Mod+9".focus-workspace = 9; # Workspace 9
  "Mod+0".focus-workspace = 10; # Workspace 10
  "Mod+Shift+1".move-column-to-workspace = 1; # Move column to workspace 1
  "Mod+Shift+2".move-column-to-workspace = 2; # Move column to workspace 2
  "Mod+Shift+3".move-column-to-workspace = 3; # Move column to workspace 3
  "Mod+Shift+4".move-column-to-workspace = 4; # Move column to workspace 4
  "Mod+Shift+5".move-column-to-workspace = 5; # Move column to workspace 5
  "Mod+Shift+6".move-column-to-workspace = 6; # Move column to workspace 6
  "Mod+Shift+7".move-column-to-workspace = 7; # Move column to workspace 7
  "Mod+Shift+8".move-column-to-workspace = 8; # Move column to workspace 8
  "Mod+Shift+9".move-column-to-workspace = 9; # Move column to workspace 9
  "Mod+Shift+0".move-column-to-workspace = 10; # Move column to workspace 10

  "Mod+BracketLeft".consume-or-expel-window-left = _: { }; # Consume/expel window left
  "Mod+BracketRight".consume-or-expel-window-right = _: { }; # Consume/expel window right
  "Mod+Comma".consume-window-into-column = _: { }; # Consume window into column
  "Mod+Period".expel-window-from-column = _: { }; # Expel window from column

  "Mod+R".switch-preset-column-width = _: { }; # Preset column width
  "Mod+Shift+R".switch-preset-column-width-back = _: { }; # Preset column width (back)
  "Mod+Ctrl+Shift+R".switch-preset-window-height = _: { }; # Preset window height
  "Mod+Ctrl+R".reset-window-height = _: { }; # Reset window height

  "Mod+F".maximize-column = _: { }; # Maximize column
  "Mod+Shift+F".fullscreen-window = _: { }; # Fullscreen window
  "Mod+M".maximize-window-to-edges = _: { }; # Maximize window to edges
  "Mod+Ctrl+F".expand-column-to-available-width = _: { }; # Expand column to available width
  "Mod+C".center-column = _: { }; # Center column
  "Mod+Ctrl+C".center-visible-columns = _: { }; # Center visible columns

  "Mod+Minus".set-column-width = "-10%"; # Column width -10%
  "Mod+Equal".set-column-width = "+10%"; # Column width +10%
  "Mod+Shift+Minus".set-window-height = "-10%"; # Window height -10%
  "Mod+Shift+Equal".set-window-height = "+10%"; # Window height +10%

  "Mod+V".toggle-window-floating = _: { }; # Toggle floating
  "Mod+Shift+V".switch-focus-between-floating-and-tiling = _: { }; # Switch floating/tiling focus
  "Mod+W".toggle-column-tabbed-display = _: { }; # Toggle tabbed display

  "Print".screenshot = _: { }; # Screenshot
  "Ctrl+Print".screenshot-screen = _: { }; # Screenshot screen
  "Alt+Print".screenshot-window = _: { }; # Screenshot window

  "XF86AudioRaiseVolume".spawn-sh = "noctalia-shell ipc call volume increase"; # Volume up
  "XF86AudioLowerVolume".spawn-sh = "noctalia-shell ipc call volume decrease"; # Volume down
  "XF86AudioMute".spawn-sh = "noctalia-shell ipc call volume muteOutput"; # Mute
  "XF86AudioMicMute".spawn-sh = "noctalia-shell ipc call volume muteInput"; # Mute microphone
  "XF86AudioPlay".spawn-sh = "noctalia-shell ipc call media playPause"; # Play/pause
  "XF86AudioPause".spawn-sh = "noctalia-shell ipc call media pause"; # Pause
  "XF86AudioStop".spawn-sh = "noctalia-shell ipc call media stop"; # Stop
  "XF86AudioNext".spawn-sh = "noctalia-shell ipc call media next"; # Next track
  "XF86AudioPrev".spawn-sh = "noctalia-shell ipc call media previous"; # Previous track
  "XF86MonBrightnessUp".spawn-sh = "noctalia-shell ipc call brightness increase"; # Brightness up
  "XF86MonBrightnessDown".spawn-sh = "noctalia-shell ipc call brightness decrease"; # Brightness down

  "Mod+Shift+Escape" = _: { # Toggle keyboard shortcuts inhibit
    props.allow-inhibiting = false;
    content.toggle-keyboard-shortcuts-inhibit = _: { };
  };
  # "Mod+Shift+E".quit = _: { };
  # "Ctrl+Alt+Delete".quit = _: { };
  "Mod+Shift+T".spawn-sh = "alacritty -T Worklog -e worklog sync"; # Worklog sync
  "Mod+Ctrl+W".spawn-sh = "alacritty -T Network -e nmtui"; # Network (nmtui)
  "Mod+Ctrl+B".spawn-sh = "alacritty -T Bluetooth -e bluetuith"; # Bluetooth (bluetuith)
  "Ctrl+Shift+Escape".spawn-sh = "alacritty --class btop -T btop -e btop --preset 0"; # System monitor (btop)
  "Mod+Shift+P".power-off-monitors = _: { }; # Power off monitors
  "Mod+Shift+W".spawn-sh = "noctalia-shell ipc call wallpaper random"; # Random wallpaper
  "Mod+Shift+N".spawn-sh = "noctalia-shell ipc call nightLight toggle"; # Night light
}
