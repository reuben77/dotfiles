-- Customize Treesitter

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      -- Vim/Neovim
      "lua",
      "vim",
      "vimdoc",
      
      -- Python
      "python",
      "rst",           -- reStructuredText for Python docs
      
      -- Web/Config formats
      "html",
      "css",
      "javascript",
      "typescript",
      "json",
      "jsonc",
      "yaml",
      "toml",
      "ini",
      
      -- Documentation
      "markdown",
      "markdown_inline",
      
      -- Shell
      "bash",
      "fish",
      
      -- Git
      "gitcommit",
      "gitignore",
      "gitattributes",
      
      -- Other useful parsers
      "regex",
      "diff",
      "comment",
      "requirements",  -- Python requirements.txt
    },
    -- Enable indentation module for Python
    indent = {
      enable = true,
      disable = {},
    },
    -- Enable incremental selection for Python
    incremental_selection = {
      enable = true,
      keymaps = {
        init_selection = "<C-space>",
        node_incremental = "<C-space>",
        scope_incremental = false,
        node_decremental = "<bs>",
      },
    },
  },
}
