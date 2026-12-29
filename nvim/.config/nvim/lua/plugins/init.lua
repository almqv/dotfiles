return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- load in time for format-on-save
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- NvChad v2.5 targets the nvim-treesitter `main` rewrite, which needs Neovim >= 0.12.
  -- Neovim here is 0.11 (nix), so stay on the frozen `master` branch and its classic setup.
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    build = ":TSUpdate",
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "c",
        "markdown",
        "markdown_inline",
        "prisma",
        "haskell",
        "python",
        "zig",
        "rust",
        "vhdl",
        "scala",
        "verilog",
        "commonlisp", -- filetype `lisp`: .lisp, .lsp, .asd, .el, .egg (autocmds.lua)
      },
      highlight = {
        enable = true,
        use_languagetree = true,
      },
      indent = {
        enable = true,
        -- disable = {
        --   "python"
        -- },
      },
    },
  },

  {
    "folke/todo-comments.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },
}
