# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Hyprland Configuration Overview

This is a Hyprland window manager configuration for CachyOS with a dual 4K monitor setup. The configuration follows a modular architecture with configurations split into separate files for maintainability.

## Commands and Operations

### Reloading Configuration
After making changes to any configuration file:
```bash
hyprctl reload
```

### Managing Hyprland
- **Reload waybar**: Press `Super + O`
- **Exit Hyprland**: Press `Super + Shift + M`
- **Lock screen**: Press `Super + L`

### Screenshot Commands
The configuration includes custom screenshot scripts:
```bash
# Area screenshot to clipboard
~/.config/hypr/scripts/screenshot_area

# Full screen screenshot to clipboard
~/.config/hypr/scripts/screenshot_full

# Area selection with slurp
~/.config/hypr/scripts/screenshot
```

## Architecture and Structure

### Configuration Hierarchy
```
hyprland.conf          # Main entry point, sources all modules
├── config/
│   ├── animations.conf     # Window animation settings
│   ├── autostart.conf      # Programs launched at startup
│   ├── colors.conf         # CachyOS color scheme
│   ├── decorations.conf    # Window borders, blur, shadows
│   ├── defaults.conf       # Default applications
│   ├── environment.conf    # Environment variables
│   ├── input.conf         # Mouse/touchpad settings
│   ├── keybinds.conf      # All keyboard shortcuts
│   ├── monitor.conf       # Display configuration
│   ├── variables.conf     # Layout, gaps, misc settings
│   └── windowrules.conf   # Per-application window rules
└── hyprpaper.conf         # Wallpaper configuration
```

### Key Design Decisions

1. **Modular Configuration**: Each aspect is in its own file, making it easy to modify specific features without affecting others.

2. **Monitor Setup**: 
   - HDMI-A-1: Primary display (3840x2160@60Hz), workspaces 1-5
   - DP-3: Secondary display (3840x2160@60Hz), workspaces 6-10
   - VRR enabled for both monitors

3. **Development Integration**:
   - Quick access to development tools via keybinds (VS Code, Neovim, terminals)
   - Claude AI integration with dedicated shortcuts
   - Multiple terminal emulators configured (kitty, ptyxis)

4. **Window Management**:
   - Dwindle layout as default
   - Smart gaps and window snapping enabled
   - Application-specific rules in windowrules.conf

### Important Variables
- `$mainMod = SUPER` - Primary modifier key for all shortcuts
- Screenshot directory: `~/Pictures/Screenshots/`
- Default terminal: ptyxis
- Default file manager: thunar
- Default launcher: fuzzel

### Extending the Configuration
To add custom configurations without modifying the core files:
1. Create `~/.config/hypr/config/user-config.conf`
2. Uncomment the source line in hyprland.conf