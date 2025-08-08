source /usr/share/cachyos-fish-config/cachyos-config.fish

# PATH management with error checking
if test -d ~/.npm-global/bin; and not contains ~/.npm-global/bin $PATH
    fish_add_path ~/.npm-global/bin
end

# Development paths
if test -d ~/Documents/projects/system-tools; and not contains ~/Documents/projects/system-tools $PATH
    fish_add_path ~/Documents/projects/system-tools
end

if test -d ~/.local/share/nvim/mason/bin; and not contains ~/.local/share/nvim/mason/bin $PATH
    fish_add_path ~/.local/share/nvim/mason/bin
end

# Add ~/bin to PATH for custom scripts
if test -d ~/bin; and not contains ~/bin $PATH
    fish_add_path ~/bin
end

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    # Empty function to disable the greeting
end

# Development environment variables
set -gx PYTHONDONTWRITEBYTECODE 1
set -gx PYTHONUNBUFFERED 1
set -gx EDITOR nvim
set -gx VISUAL nvim

# Enhanced aliases for development workflow
# Directory navigation
alias cd..='cd ..'
alias cd..='cd ..'
# Git shortcuts
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline -10'

# Python development
alias py='python3'
alias venv='python3 -m venv'
alias activate='source venv/bin/activate'

# System monitoring (RTX 3090)
alias gpu='nvidia-smi'
alias temps='sensors'
alias mem='free -h'

# Editor shortcuts
alias n='nvim'

# Claude Code System Session Manager
function claudeX
    # Check if claude command exists
    if not command -v claude &>/dev/null
        printf "\033[1;31mError: claude command not found\033[0m\n"
        printf "Install with: npm install -g @anthropic-ai/claude-cli\n"
        return 1
    end

    # Clear any previous sudo timestamp
    sudo -k

    # Print session header
    printf "\033[1;36m═══ Claude Code System Session ═══\033[0m\n"
    printf "Enter password once for 2-hour session:\n"

    # Authenticate sudo (you'll enter password here)
    if not sudo -v
        printf "\033[1;31m✗ Authentication failed\033[0m\n"
        return 1
    end

    # Verify authentication worked
    if not sudo -n true 2>/dev/null
        printf "\033[1;31m✗ Sudo verification failed\033[0m\n"
        return 1
    end

    # Success message
    printf "\033[1;32m✓ Authenticated for 2 hours\033[0m\n\n"

    # Start background keepalive
    # This refreshes the timestamp every 50 seconds (under 60 to be safe)
    fish -c 'while true
        sudo -n true 2>/dev/null
        if test $status -ne 0
            break
        end
        sleep 50
    end' &
    set -g CLAUDE_SUDO_KEEPER $last_pid

    # Mark this as a system session
    set -gx CLAUDE_SYSTEM_MODE 1

    # Run Claude Code with all permissions
    claude --dangerously-skip-permissions $argv

    # Cleanup on exit
    set -l exit_code $status

    # Kill keepalive
    if set -q CLAUDE_SUDO_KEEPER
        kill $CLAUDE_SUDO_KEEPER 2>/dev/null
        set -e CLAUDE_SUDO_KEEPER
    end

    # Clean environment
    set -e CLAUDE_SYSTEM_MODE

    # Reset sudo timestamp
    sudo -k

    printf "\033[1;36m═══ Session Ended ═══\033[0m\n"
    
    return $exit_code
end

# Shorter alias
alias cx='claudeX'

# Function to kill stuck keepalive
function claudeX-kill
    if set -q CLAUDE_SUDO_KEEPER
        kill $CLAUDE_SUDO_KEEPER 2>/dev/null
        printf "Killed sudo keepalive process (PID: $CLAUDE_SUDO_KEEPER)\n"
        set -e CLAUDE_SUDO_KEEPER
    else
        printf "No active keepalive process\n"
    end
    
    # Also reset sudo just in case
    sudo -k
    printf "Sudo timestamp cleared\n"
end

# Function to check session status
function claudeX-status
    if set -q CLAUDE_SUDO_KEEPER
        if kill -0 $CLAUDE_SUDO_KEEPER 2>/dev/null
            printf "\033[1;32m✓ Keepalive active (PID: $CLAUDE_SUDO_KEEPER)\033[0m\n"
        else
            printf "\033[1;31m✗ Keepalive dead but variable set\033[0m\n"
            set -e CLAUDE_SUDO_KEEPER
        end
    else
        printf "\033[1;33m○ No active session\033[0m\n"
    end
    
    if sudo -n true 2>/dev/null
        printf "\033[1;32m✓ Sudo authenticated\033[0m\n"
    else
        printf "\033[1;31m✗ Sudo not authenticated\033[0m\n"
    end
    
    if set -q CLAUDE_SYSTEM_MODE
        printf "\033[1;32m✓ System mode enabled\033[0m\n"
    else
        printf "\033[1;33m○ System mode disabled\033[0m\n"
    end
end

# Project structure visualization for AI collaboration
alias ptree='tree --dirsfirst -I "__pycache__|*.pyc|.git|.venv|node_modules" > project_structure.md'
alias ptree-python='tree --dirsfirst -I "__pycache__|*.pyc|.git|.venv|*.egg-info|.pytest_cache" -P "*.py|*.md|*.txt|*.yaml|*.toml" > python_project.md'
alias ptree-depth='tree --dirsfirst -I "__pycache__|*.pyc|.git|.venv|node_modules" -L 3 > project_overview.md'

# Quick navigation to project directories
alias proj='cd ~/Documents/projects'
alias pyproj='cd ~/Documents/projects/python'
alias systools='cd ~/Documents/projects/system-tools'
alias loveproj='cd ~/Documents/projects/love2d'

# Development functions
# Quick virtual environment creation and activation
function mkvenv
    python3 -m venv venv
    source venv/bin/activate
    pip install --upgrade pip
end

# Project starter
function newpy
    if test (count $argv) -eq 0
        echo "Usage: newpy <project_name>"
        return 1
    end
    mkdir -p $argv[1]
    cd $argv[1]
    mkvenv
    touch main.py requirements.txt README.md
    echo "# $argv[1]" > README.md
    echo "Created new Python project: $argv[1]"
end

# System update with cleanup
function fullupdate
    echo "Starting full system update..."
    paru -Syu
    cleanup
    echo "System updated and cleaned!"
end

# LÖVE2D development functions
function runlove
    if test (count $argv) -eq 0
        love .
    else
        love $argv[1]
    end
end

function newlove
    if test (count $argv) -eq 0
        echo "Usage: newlove <project_name>"
        return 1
    end
    mkdir -p $argv[1]
    cd $argv[1]
    echo 'function love.load()
    love.window.setTitle("'$argv[1]'")
    love.graphics.setBackgroundColor(0.1, 0.1, 0.2)

    font = love.graphics.newFont(18)
    love.graphics.setFont(font)
end

function love.update(dt)
    -- Update game logic here
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Hello from '$argv[1]'!", 10, 10)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end' > main.lua
    echo 'function love.conf(t)
    t.title = "'$argv[1]'"
    t.version = "11.5"
    t.window.width = 800
    t.window.height = 600
    t.window.resizable = true
    t.window.vsync = 1
end' > conf.lua
    echo "Created new LÖVE2D project: $argv[1]"
    echo "Run with: love . or runlove"
end




set -gx GOPATH $HOME/go
if test -d $GOPATH/bin; and not contains $GOPATH/bin $PATH
    fish_add_path $GOPATH/bin
end
