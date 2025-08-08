-- AstroCommunity: import any community modules here
-- We import this file in `lazy_setup.lua` before the `plugins/` folder.
-- This guarantees that the specs are processed before any user plugins.

---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  -- Python pack includes: pyright, black, isort, debugpy
  { import = "astrocommunity.pack.python" },
  -- Additional Python tools
  { import = "astrocommunity.pack.python-ruff" },
  -- Go support
  { import = "astrocommunity.pack.go" },
  -- Markdown support for documentation
  { import = "astrocommunity.pack.markdown" },
  -- Additional markdown enhancements
  { import = "astrocommunity.markdown-and-latex.markdown-preview-nvim" },
  { import = "astrocommunity.markdown-and-latex.glow-nvim" },
  -- YAML support for config files
  { import = "astrocommunity.pack.yaml" },
  -- JSON support
  { import = "astrocommunity.pack.json" },
  -- TOML support for pyproject.toml
  { import = "astrocommunity.pack.toml" },
  -- Git integration enhancements
  { import = "astrocommunity.git.git-blame-nvim" },
  { import = "astrocommunity.git.diffview-nvim" },
  -- Colorscheme packs
  { import = "astrocommunity.colorscheme.catppuccin" },
  { import = "astrocommunity.colorscheme.tokyonight-nvim" },
  { import = "astrocommunity.colorscheme.gruvbox-nvim" },
  { import = "astrocommunity.colorscheme.dracula-nvim" },
  { import = "astrocommunity.colorscheme.kanagawa-nvim" },
  { import = "astrocommunity.colorscheme.nord-nvim" },
  { import = "astrocommunity.colorscheme.onedarkpro-nvim" },
  { import = "astrocommunity.colorscheme.nightfox-nvim" },
  -- import/override with your plugins folder
}
