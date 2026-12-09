return {
	{ name = "venv-selector.nvim", dir = "~/projects/lua/venv-selector.nvim" },
	dependencies = {
		{ name = "nvim-lspconfig", dir = "~/projects/lua/nvim-lspconfig" },
		{ name = "telescope.nvim", dir = "~/projects/lua/telescope.nvim" },
		{ name = "nvim-dap-python", dir = "~/projects/lua/nvim-dap-python" },
	},
	branch = "regexp",
	keys = {
		{ "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select virtualenv" },
		{ "<leader>vc", "<cmd>VenvSelectCached<cr>", desc = "Select cached virtualenv" },
	},
	opts = {
		name = { "venv", ".venv", "env", ".env" },
		auto_refresh = true,
	},
}
