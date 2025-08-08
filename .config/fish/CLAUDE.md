# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Fish Shell Configuration Overview

This is a Fish shell configuration for CachyOS Linux that extends the system-wide CachyOS configuration with user-specific settings. The configuration provides a modern, feature-rich shell environment with enhanced usability.

## Common Commands and Operations

### Configuration Management
```bash
# Reload fish configuration
source ~/.config/fish/config.fish

# Edit configuration
nvim ~/.config/fish/config.fish

# Check Fish shell version and paths
fish --version
echo $fish_user_paths
```

**Important**: After making changes to any `.fish` configuration files, always reload the configuration:
```bash
fish -c "source ~/.config/fish/config.fish"
```
This ensures changes take effect immediately without needing to restart the terminal.

### Package Management (via aliases)
```bash
update              # Update system packages via pacman
mirror              # Update mirrors using cachyos-rate-mirrors
cleanup             # Remove orphaned packages
fixpacman           # Remove pacman lock file if stuck
gitpkg              # Count packages from AUR (git)
rip                 # Show recently installed packages
```

### Utility Functions and Aliases
```bash
# Enhanced ls commands (using eza)
ls                  # List with icons and directories first
la                  # List all including hidden
lt                  # Tree view
l.                  # Show only dotfiles

# File operations
backup <file>       # Create timestamped backup
copy <source>       # Smart copy (handles directories)
tarnow <folder>     # Create tar.gz archive
untar <file>        # Extract tar archive

# System information
hw                  # Show hardware info
psmem               # Show process memory usage
psmem10             # Top 10 memory consumers
jctl                # View systemd journal errors

# Development shortcuts (custom additions)
# Git shortcuts
g                   # git
gs                  # git status
ga                  # git add
gc                  # git commit
gp                  # git push
gl                  # git log --oneline -10

# Python development
py                  # python3
venv                # python3 -m venv
activate            # source venv/bin/activate

# System monitoring (RTX 3090)
gpu                 # nvidia-smi
temps               # sensors
mem                 # free -h

# Quick navigation
proj                # cd ~/Documents/projects
pyproj              # cd ~/Documents/projects/python
systools            # cd ~/Documents/projects/system-tools
```

### Custom Development Functions
```bash
# Python project management
mkvenv              # Create venv, activate, and upgrade pip
newpy <name>        # Create complete Python project structure
fullupdate          # System update with cleanup (paru + cleanup)
```

## Architecture and Configuration Structure

### Configuration Hierarchy
```
~/.config/fish/
├── config.fish         # User configuration (sources CachyOS config)
├── fish_variables      # Universal variables (auto-managed)
├── conf.d/            # Drop-in configuration snippets
├── functions/         # Custom user functions
└── completions/       # Custom command completions

/usr/share/cachyos-fish-config/
├── cachyos-config.fish # System-wide CachyOS configuration
├── functions/         # CachyOS-provided functions
│   ├── done.fish     # Long-running command notifications
│   └── pure_prompt/  # Pure prompt theme files
└── conf.d/           # System configuration snippets
```

### Key Components

1. **CachyOS Base Configuration**:
   - Loaded from `/usr/share/cachyos-fish-config/cachyos-config.fish`
   - Provides aliases, functions, and prompt configuration
   - Includes Pure prompt theme with Git integration
   - Sets up done.fish for command completion notifications

2. **User Extensions**:
   - `~/.npm-global/bin` added to PATH for npm packages
   - `~/Documents/projects/system-tools` added to PATH for custom tools
   - `~/.local/share/nvim/mason/bin` added to PATH for Neovim LSP tools
   - Development environment variables set (EDITOR=nvim, PYTHON settings)
   - Ability to override fish_greeting to disable fastfetch
   - Enhanced aliases and functions for Python development workflow

3. **Notification System (done.fish)**:
   - Monitors command execution time
   - Sends notifications for commands >10 seconds
   - Window focus detection to avoid unnecessary notifications
   - Integration with Hyprland/Sway/tmux/screen

4. **Enhanced CLI Tools**:
   - `eza` replaces `ls` with icons and better formatting
   - `bat` enhances `man` pages with syntax highlighting
   - `fastfetch` provides system info on shell startup

### Extending the Configuration

To add custom functionality:

1. **Add functions**: Create files in `~/.config/fish/functions/`
   ```fish
   # ~/.config/fish/functions/myfunction.fish
   function myfunction
       # your code here
   end
   ```

2. **Add completions**: Create files in `~/.config/fish/completions/`

3. **Add configuration snippets**: Create files in `~/.config/fish/conf.d/`
   - Files are sourced alphabetically
   - Useful for modular configuration

4. **Modify main config**: Edit `~/.config/fish/config.fish`
   - Keep changes minimal to maintain CachyOS integration
   - Add after the source line to override defaults