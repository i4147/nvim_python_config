local CONFIG = require "config.switches"
return {
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      { "L3MON4D3/LuaSnip", dev = true },
      { "rafamadriz/friendly-snippets" },
      { "garymjr/nvim-snippets" },
    },
    enabled = CONFIG.completion == "cmp",
    opts = function(_, opts)
      local cmp = require "cmp"
      opts.snippet = {
        expand = function(args) vim.snippet.expand(args.body) end,
      }
      opts.mapping = cmp.mapping.preset.insert {
        ["<C-n>"] = cmp.mapping.select_next_item(),
        ["<C-p>"] = cmp.mapping.select_prev_item(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm { select = false },
        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          else
            fallback()
          end
        end, { "i", "s" }),
        ["<C-Space>"] = cmp.mapping.complete(),
      }
      opts.sources = cmp.config.sources {
        { name = "nvim_lsp" },
        { name = "path" },
        { name = "buffer" },
      }
      return opts
    end,
    config = function(_, opts)
      local cmp = require "cmp"
      cmp.setup(opts)
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      })
      cmp.setup.cmdline("/", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer" } },
      })
    end,
  },

  {
    "saghen/blink.cmp",
    dev = true,
    dependencies = {
      { "L3MON4D3/LuaSnip", dev = true, lazy = false },

      { "rafamadriz/friendly-snippets", lazy = false },
      { "garymjr/nvim-snippets", lazy = false },
    },
    enabled = CONFIG.completion == "blink",
    opts = function(_, opts)
      opts.keymap = { preset = "default" }
      opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
        documentation = { auto_show = true },
      })
      opts.sources = opts.sources or {}
      opts.sources.default = { "lsp", "path", "buffer" }
      opts.cmdline = { enabled = true }
      return opts
    end,
  },
}
