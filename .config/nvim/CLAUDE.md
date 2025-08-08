# Neovim Configuration - CLAUDE.md

## Overview
This is Reuben's Neovim configuration using **AstroNvim v4** as the base distribution.

## Key Understanding: How AstroNvim Works
- **Community Packs**: Language support is added via `lua/community.lua` imports (e.g., `astrocommunity.pack.python`)
- **Auto-configuration**: These packs automatically handle Mason, LSP, formatters, and debuggers - NO manual setup needed
- **Lazy loading**: Everything is managed by lazy.nvim package manager

## Current Language Support
Check `lua/community.lua` for active language packs:
- Python (pyright, black, isort, debugpy)
- Go (gopls, goimports, etc.)
- Markdown (marksman, preview tools)
- YAML, JSON, TOML
- Godot/GDScript

## CRITICAL: Before Suggesting Any Changes
1. **Check what already works**: Run `which <tool>` or check `~/.local/share/nvim/mason/bin/`
2. **Trace existing patterns**: If Python LSP works, new languages follow the same pattern
3. **Assume it's automated**: AstroNvim community packs handle everything automatically
4. **Never suggest manual Mason commands**: Just add to `community.lua` and run `:Lazy sync`

## Common Operations
- **Add language support**: Edit `lua/community.lua`, add import, run `:Lazy sync`
- **Update plugins**: `:Lazy sync`
- **Check LSP status**: `:LspInfo`
- **View Mason packages**: `:Mason` or check `~/.local/share/nvim/mason/bin/`

## File Structure
```
~/.config/nvim/
├── init.lua          # Entry point (don't modify)
├── lua/
│   ├── community.lua # Language pack imports (main config point)
│   └── plugins/      # Custom plugin configs (mostly disabled templates)
└── lazy-lock.json    # Plugin version lock file
```

## Important Files
- `lua/community.lua` - Where language support is configured
- `lua/plugins/*.lua` - Most have `if true then return {} end` (disabled templates)
- Mason binaries: `~/.local/share/nvim/mason/bin/`

## Common Issues
- **Lazy sync errors**: Often due to local git changes in plugin dirs
  - Solution: Navigate to plugin dir, `git restore .` or remove and reinstall
- **LSP not starting**: Check if tool is in Mason bin directory first
- **Missing features**: Check if community pack exists before manual config

## Golden Rule
**Everything is already automated through AstroNvim community packs. If something doesn't work, you're probably overthinking it.**

## CRITICAL LESSONS LEARNED

### When Adding New Language Support
1. **SEARCH FIRST**: Use web search for "{language} Neovim LSP issues" BEFORE making changes
2. **TEST SIMPLEST CONFIG**: Try basic `require('lspconfig').{language}.setup({})` before complex setups
3. **CHECK DEFAULT PORTS/SETTINGS**: Many LSPs have specific requirements (ports, bindings, etc.)
4. **COMMUNITY PACKS CAN BREAK**: Not all community packs work perfectly - if issues persist, remove and use manual setup

### Debugging LSP Issues
1. **Verify the tool is running**: `ps aux | grep {toolname}`, check ports with `ss -tlnp`
2. **Check filetype detection**: `:set ft?` - if wrong filetype, LSP won't start
3. **Test connection manually**: For network LSPs, test with telnet/nc to verify connectivity
4. **Read the logs**: `/home/bob/.local/state/nvim/lsp.log` has actual errors

### What Actually Works
- **Simple is better**: 3-line configs often work better than complex community packs
- **Default settings first**: Use default ports/settings unless you have a specific reason
- **One change at a time**: Don't create multiple config files - make one change, test, repeat

### Godot Specific Setup (Working Config)
```lua
-- In lua/plugins/godot-simple.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      require("lspconfig").gdscript.setup({})
      return opts
    end,
  },
}
```
- Godot Editor Settings: Use default port 6005, Remote Host: 127.0.0.1
- External Editor: `/usr/bin/kitty` with flags `-e nvim {file} +{line}:{col}`

### Red Flags to Avoid
- Creating multiple config files for the same feature
- Changing ports without checking defaults
- Not searching for known issues when standard setup fails
- Assuming complex community packs "just work"
- Making environment variable changes when not needed