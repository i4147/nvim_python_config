local CONFIG = require "config.switches"
local use_ty = CONFIG.type_checker == "ty"

return {
  {
    "neovim/nvim-lspconfig",
    --		opts = function(_, opts)
    --			opts.diagnostics = {
    --				virtual_text = { prefix = "●" },
    --				severity_sort = true,
    --				float = { border = "rounded", source = "if_many" },
    --			}
    --		end,
    opts = {
      diagnostics = {
        virtual_text = { prefix = "●" },
        severity_sort = true,
        float = { border = "rounded", source = "if_many" },
      },
      servers = {
        pyright = {
          enabled = not use_ty,
          settings = { python = { analysis = { typeCheckingMode = "standard" } } },
        },

        ruff = {
          cmd = { "ruff", "server" },
          enabled = true,
          on_attach = function(client) client.server_capabilities.hoverProvider = false end,
        },

        ty = {
          enabled = use_ty,
          cmd = { "ty", "server" },
          filetypes = { "python" },
        },
      },
    },
  },
}

--			setup = {
--				ruff = function(_, opts)
--					opts.capabilities.hoverProvider = false
--					return opts
--				end,
--			},
