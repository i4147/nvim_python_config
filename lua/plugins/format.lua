return {
	{
		dir = "~/projects/lua/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ async = true, lsp_format = "fallback" })
				end,
				mode = { "n", "v" },
				desc = "Format (ruff)",
			},
			{
				"<leader>i",
				function()
					require("conform").format({ formatters = { "ruff_organize_imports" }, lsp_format = "never" })
				end,
				desc = "Organize imports (ruff)",
			},
			{
				"<leader>cx",
				function()
					require("conform").format({ formatters = { "ruff_fix" }, lsp_format = "never" })
				end,
				desc = "Ruff fix all",
			},
			{
				"<leader>tf",
				function()
					vim.g.disable_autoformat = not vim.g.disable_autoformat
					vim.notify("Format on save: " .. (vim.g.disable_autoformat and "OFF" or "ON"))
				end,
				desc = "Toggle format on save",
			},
		},
		opts = {
			formatters_by_ft = {
				-- add "ruff_organize_imports" before "ruff_format" to also sort imports on save
				python = { "ruff_format" },
				lua = { "stylua" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},
			format_on_save = function()
				if vim.g.disable_autoformat then
					return
				end
				return { timeout_ms = 1500, lsp_format = "never" }
			end,
		},
	},
}