return {
	{ name = "conform.nvim", dir = "~/projects/lua/conform.nvim" },
	opts = {
		formatters_by_ft = {
			python = { "ruff_fix", "ruff_organize_imports", "ruff_format" },
			lua = { "stylua" },
			sh = { "shfmt" },
		},
	},
}
