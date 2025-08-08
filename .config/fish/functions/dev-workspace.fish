function dev-workspace --description "Launch Kitty with Claude Code, Neovim, and terminal panes"
    # Check if wtype is installed
    if not command -v wtype &> /dev/null
        echo "wtype is required for automation. Install with: paru -S wtype"
        echo ""
        echo "Manual setup instructions:"
        echo "1. Open Kitty"
        echo "2. Press Ctrl+Shift+D to split vertically"
        echo "3. Press Alt+L to move to right pane"
        echo "4. Press Ctrl+Shift+S to split horizontally"
        echo "5. Press Alt+H to go back to left pane"
        echo "6. Run 'claude' in left pane"
        echo "7. Press Alt+L to go to right pane"
        echo "8. Run 'nvim' in right pane"
        echo "9. Press Alt+J to go to bottom pane for terminal"
        return 1
    end
    
    # Launch Kitty
    kitty &
    
    # Give Kitty time to start
    sleep 0.5
    
    # Create vertical split (right pane)
    wtype -M ctrl -M shift -k d
    sleep 0.1
    
    # Move to right pane
    wtype -M alt -k l
    sleep 0.1
    
    # Create horizontal split in right pane (bottom pane)
    wtype -M ctrl -M shift -k s
    sleep 0.1
    
    # Move back to left pane
    wtype -M alt -k h
    sleep 0.1
    
    # Launch Claude Code in left pane
    wtype "claude"
    wtype -k Return
    sleep 0.2
    
    # Move to right pane (top-right)
    wtype -M alt -k l
    sleep 0.1
    
    # Launch Neovim in right pane
    wtype "nvim"
    wtype -k Return
    sleep 0.2
    
    # Move to bottom pane - ready for commands
    wtype -M alt -k j
    
    echo "Development workspace ready!"
    echo "Left: Claude Code | Right: Neovim | Bottom: Terminal"
end