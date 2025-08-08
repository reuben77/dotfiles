# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Kitty Terminal Configuration

This directory contains configuration for the Kitty terminal emulator, Reuben's primary terminal on CachyOS.

## Key Configuration

### Font Settings
- **Font**: JetBrains Mono Nerd Font (size 14)
- **Line height**: 110% for better readability
- Supports bold, italic, and bold italic variants

### Theme
- **Color scheme**: Gruvbox Dark
- **Background**: #282828
- **Foreground**: #ebdbb2
- Full 16-color palette configured

### Window Settings
- **Padding**: 8px
- **Initial size**: 900x600
- **Placement**: Center of screen
- Window decorations enabled

## Common Tasks

### Reload Configuration
```bash
# Reload config without restarting (inside Kitty)
ctrl+shift+f5

# Or from command line
kill -SIGUSR1 $(pidof kitty)
```

### Test Configuration
```bash
# Check for syntax errors
kitty --debug-config

# List all options with current values
kitty +list-fonts
```

### Font Management
```bash
# List available fonts
kitty +list-fonts

# Test specific font
kitty --debug-font-fallback
```

## Kitty-Specific Features

### Layouts
- Default to single window
- Can use splits with `ctrl+shift+enter`

### Integration with Fish
- Shell integration automatically detected
- Supports Fish's directory tracking

### Performance
- GPU accelerated rendering
- Optimized for 4K displays

## Important Notes

1. Kitty reads this config file on startup
2. Some changes require restart, others can be reloaded
3. Kitty uses OpenGL for rendering - ensure GPU drivers are working
4. The Nerd Font is required for icons in Neovim and other tools

## Troubleshooting

If fonts don't render correctly:
```bash
# Verify font installation
fc-list | grep -i "jetbrains"

# Clear font cache
fc-cache -fv

# Test in Kitty
kitty --debug-font-fallback
```

## Related Files
- Global Neovim config: `~/.config/nvim/`
- Fish shell config: `~/.config/fish/`
- Hyprland integration: `~/.config/hypr/hyprland.conf` (launches kitty with Super+Return)