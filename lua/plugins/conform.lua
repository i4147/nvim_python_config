return {
	{
		"stevearc/conform.nvim",
		--		opts = {
		--			formatters_by_ft = {
		--				python = { "ruff_organize_imports", "ruff_format" },
		--			},
		--			format_on_save = function(bufnr)
		--				if vim.bo[bufnr].filetype ~= "python" then
		--					return nil
		--				end
		--				return { timeout_ms = 2000, lsp_format = "never" }
		--			end,
		--		},
		keys = {
			{
				"<leader>f",
				function()
					require("conform").format({ formatters = { "ruff_format" }, timeout_ms = 2000 })
				end,
				desc = "Format (ruff)",
			},
			{
				"<leader>i",
				function()
					require("conform").format({ formatters = { "ruff_organize_imports" }, timeout_ms = 2000 })
				end,
				desc = "Sort imports (ruff)",
			},
		},
	},
}
