# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Configuration Directory Overview

This is Reuben's main configuration directory (`~/.config`) on CachyOS (Arch-based Linux) with Wayland/Hyprland desktop environment. Contains configurations for all major applications and development tools.

## Development Tools and Commands

### Neovim Development Environment

The main editor is Neovim with comprehensive Python development setup including LSP, formatting, testing, and debugging capabilities.

Key commands for Neovim development:
- Install/update plugins: `:Lazy update`
- Install language servers: `:MasonInstall pyright debugpy black isort`
- Check health/troubleshoot: `:checkhealth`

### Python Development

Python tools are configured through Neovim's integration:
- **LSP**: pyright for code intelligence
- **Formatting**: black and isort (run with `<Space>f` in Neovim)
- **Testing**: pytest integration through neotest plugin
- **Debugging**: debugpy with DAP support
- **Virtual environments**: Managed through venv-selector plugin

To ensure Python tools are available:
```bash
# System-wide installation
sudo pacman -S python-black python-isort python-flake8

# Or in virtual environment
pip install black isort flake8 pytest
```

### Terminal Environment

- **Shell**: Fish shell with NPM global binaries in PATH
- **Terminal emulators**: Kitty (primary) and Alacritty
- **Font**: JetBrains Mono Nerd Font for icon support

## Architecture and Structure

The configuration follows a modular approach:

### Neovim Configuration (`~/.config/nvim/`)
- `init.lua`: Entry point that loads all modules
- `lua/config/`: Core settings (options, keymaps, autocmds, lazy.nvim setup)
- `lua/plugins/`: Individual plugin configurations organized by functionality:
  - `lsp.lua`: Language server protocol setup
  - `completion.lua`: Auto-completion configuration
  - `python.lua`: Python-specific tools
  - `ui.lua`: UI enhancements
  - `claude-code.lua`: Claude Code integration

### Desktop Environment (`~/.config/hypr/`)
- Hyprland Wayland compositor with modular configuration split into:
  - Main config file with sourced components
  - Separate files for monitors, workspaces, keybindings, etc.

The configuration emphasizes developer productivity with extensive keybindings, AI assistance integration, and optimized settings for 4K displays.

## Key Configuration Relationships

### Display Stack
1. **Hyprland** (`hypr/`) → Window manager and compositor
2. **Waybar** (`waybar/`) → Status bar displaying workspaces, system info
3. **Mako** (`mako/`) → Notification daemon
4. **Wofi** (`wofi/`) → Application launcher (dmenu replacement)
5. **Hyprpaper** → Wallpaper manager (config in `hypr/`)

### Terminal Stack
1. **Kitty** (`kitty/`) → Primary GPU-accelerated terminal
2. **Alacritty** (`alacritty/`) → Backup terminal emulator
3. **Fish** (`fish/`) → Interactive shell with custom functions
4. **Micro** (`micro/`) → Terminal text editor

### Development Stack
1. **Neovim** (`nvim/`) → Primary code editor with LSP
2. **Fish functions** → Shell automation and shortcuts
3. **Git** → Version control (global config in `~/.gitconfig`)

## Important Interactions

### Hyprland Integration
- **Super+Return**: Opens Kitty terminal
- **Super+N**: Opens Neovim in Kitty
- **Super+Space**: Opens Wofi launcher
- **Super+Shift+C**: Launches Claude Code
- **Super+Shift+R**: Resumes Claude session

### Shell Environment
- Fish sources custom functions from `fish/functions/`
- PATH includes local bin directories
- Abbreviations provide Git and system shortcuts

### Font Dependencies
- JetBrains Mono Nerd Font required for:
  - Kitty terminal
  - Neovim icons
  - Waybar symbols

## Common Configuration Tasks

### Reload Configurations
```bash
# Hyprland
hyprctl reload

# Waybar
killall waybar && waybar &

# Fish shell
source ~/.config/fish/config.fish

# Kitty (from within Kitty)
ctrl+shift+f5
```

### Check Configuration Health
```bash
# Neovim
nvim -c ':checkhealth'

# Hyprland
hyprctl version

# Font availability
fc-list | grep -i "jetbrains"
```

## Directory-Specific CLAUDE.md Files

Several subdirectories have their own CLAUDE.md:
- `hypr/CLAUDE.md` - Hyprland window manager specifics
- `nvim/CLAUDE.md` - Neovim configuration details
- `fish/CLAUDE.md` - Fish shell functions and abbreviations
- `waybar/CLAUDE.md` - Status bar configuration
- `kitty/CLAUDE.md` - Terminal emulator settings

## Troubleshooting

### Missing Icons/Symbols
```bash
# Install Nerd Fonts
paru -S ttf-jetbrainsmono-nerd

# Clear font cache
fc-cache -fv
```

### Application Not Launching
```bash
# Check if in PATH
which <application>

# Check Wayland compatibility
env | grep -i wayland
```

### Configuration Not Loading
1. Check file permissions
2. Verify syntax (especially JSON files)
3. Check logs: `journalctl -xe`