return {
	{
		"nvim-dap",
		dir = "~/projects/lua/nvim-dap",
		lazy = true,
		dependencies = {
			{ "nvim-dap-ui", dir = "~/projects/lua/nvim-dap-ui", lazy = true },
			{ "nvim-dap-virtual-text", dir = "~/projects/lua/nvim-dap-virtual-text", lazy = true },
		},
	},
	{
		"nvim-dap-python",
		dir = "~/projects/lua/nvim-dap-python",
		config = function()
			local python = vim.env.VIRTUAL_ENV and (vim.env.VIRTUAL_ENV .. "/bin/python") or "python3"
			require("dap-python").setup(python)
		end,
	},
}
