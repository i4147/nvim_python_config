return {
	{ name = "mason-lspconfig.nvim", dir = "~/projects/lua/mason-lspconfig.nvim" },
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ name = "mason.nvim", dir = "~/projects/lua/mason.nvim" },
	},
	opts = {
		ensure_installed = { "pyright", "ruff" },
		automatic_installation = false,
	},
}
