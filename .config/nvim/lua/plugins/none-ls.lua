-- Customize None-ls sources

---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    -- opts variable is the default configuration table for the setup function call
    local null_ls = require "null-ls"

    -- Check supported formatters and linters
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/formatting
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/diagnostics

    -- Only insert new sources, do not replace the existing ones
    -- (If you wish to replace, use `opts.sources = {}` instead of the `list_insert_unique` function)
    opts.sources = require("astrocore").list_insert_unique(opts.sources, {
      -- Python formatters
      null_ls.builtins.formatting.black.with({
        extra_args = { "--line-length", "88" },
      }),
      null_ls.builtins.formatting.isort.with({
        extra_args = { "--profile", "black" },
      }),
      
      -- Python linters (in addition to ruff-lsp)
      null_ls.builtins.diagnostics.mypy.with({
        extra_args = { "--ignore-missing-imports" },
      }),
      null_ls.builtins.diagnostics.pylint.with({
        extra_args = { "--disable=C0111" }, -- disable missing docstring
      }),
      
      -- Markdown, JSON, YAML formatting
      null_ls.builtins.formatting.prettier.with({
        filetypes = { "markdown", "json", "yaml", "yml" },
      }),
      
      -- Lua formatting
      null_ls.builtins.formatting.stylua,
    })
  end,
}
