
local CONFIG = require("config.switches")

return {
  -- VSCode theme as default
  { "Mofiqul/vscode.nvim", priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "vscode" } },

  -- LSP: pyright or ty, switchable. Ruff is handled by the python extra.
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}
      -- LazyVim's python extra may use basedpyright, so turn it off
      opts.servers.basedpyright = { enabled = false }
      opts.servers.pyright = { enabled = CONFIG.type_checker == "pyright" }
      opts.servers.ty = {
        enabled = CONFIG.type_checker == "ty",
        cmd = { "ty", "server" },
        filetypes = { "python" },
        root_dir = function(fname)
          return vim.fs.root(fname, { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" })
        end,
      }
      return opts
    end,
    keys = {
      { "<C-Space>", function() vim.diagnostic.setloclist({ open = true }) end, desc = "Buffer diagnostics" },
      { "<C-@>", function() vim.diagnostic.setloclist({ open = true }) end, desc = "Buffer diagnostics (terminal)" },
    },
  },

  -- Format and sort imports with ruff on save
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
      },
      format_on_save = { timeout_ms = 2000, lsp_format = "fallback" },
    },
    keys = {
      { "<leader>f", function() require("conform").format({ async = true, lsp_format = "fallback" }) end, desc = "Format (ruff)" },
      { "<leader>i", function() require("conform").format({ formatters = { "ruff_organize_imports" } }) end, desc = "Sort imports (ruff)" },
    },
  },

  -- Debugging extra keys, on top of LazyVim's dap defaults
  {
    "mfussenegger/nvim-dap",
    keys = {
      { "<leader>dr", function()
          local dap = require("dap")
          if dap.session() then
            dap.run_to_cursor()
            return
          end
          local key = "run_to_cursor_once"
          dap.listeners.after.event_stopped[key] = function()
            dap.listeners.after.event_stopped[key] = nil
            dap.run_to_cursor()
          end
          dap.run({
            type = "python",
            request = "launch",
            name = "Current file",
            program = vim.fn.expand("%:p"),
            console = "integratedTerminal",
            justMyCode = true,
            stopOnEntry = true,
          })
        end, desc = "Debug: start here & run to cursor" },
      { "<leader>dc", function() require("dap").run_to_cursor() end, desc = "Debug: run to cursor" },
      { "<leader>dq", function() require("dap").terminate() end, desc = "Debug: stop" },
    },
  },
}
