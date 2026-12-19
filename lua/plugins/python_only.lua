return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = {
        "python",
        "lua",
        "vim",
        "vimdoc",
        "query",
        "regex",
        "bash",
        "markdown",
        "markdown_inline",
        "toml",
        "json",
      }

      opts.auto_install = false
    end,
  },
}
