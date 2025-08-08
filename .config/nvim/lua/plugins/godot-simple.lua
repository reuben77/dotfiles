-- Simple working Godot LSP setup
return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      require("lspconfig").gdscript.setup({})
      return opts
    end,
  },
  {
    "AstroNvim/astrocore",
    opts = function(_, opts)
      -- Set up server pipe for Godot communication
      local pipepath = vim.fn.stdpath("cache") .. "/server.pipe"
      if not vim.loop.fs_stat(pipepath) then
        vim.fn.serverstart(pipepath)
      end
      return opts
    end,
  },
}