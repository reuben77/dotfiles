-- Markdown-specific configurations
return {
  -- Configure markdown preview
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    ft = { "markdown" },
    build = function() vim.fn["mkdp#util#install"]() end,
    keys = {
      { "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown Preview" },
    },
    config = function()
      vim.g.mkdp_theme = "dark"
    end,
  },
  
  -- Configure glow.nvim for terminal markdown preview
  {
    "ellisonleao/glow.nvim",
    cmd = "Glow",
    keys = {
      { "<leader>mg", "<cmd>Glow<cr>", desc = "Preview with Glow" },
    },
  },
  
  -- Add conceal for better markdown viewing
  {
    "AstroNvim/astrocore",
    opts = {
      autocmds = {
        markdown_conceal = {
          {
            event = "FileType",
            pattern = "markdown",
            callback = function()
              vim.opt_local.conceallevel = 2
              vim.opt_local.concealcursor = "nc"
            end,
          },
        },
      },
    },
  },
}