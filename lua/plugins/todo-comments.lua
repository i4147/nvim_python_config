return {
	{ name = "todo-comments.nvim", dir = "~/projects/lua/todo-comments.nvim" },
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { { name = "plenary.nvim", dir = "~/projects/lua/plenary.nvim" } },
	keys = {
		{ "<leader>st", "<cmd>TodoTelescope<cr>", desc = "Todo" },
		{ "<leader>sT", "<cmd>TodoTelescope keywords=TODO,FIX,FIXME<cr>", desc = "Todo/Fix/Fixme" },
	},
	opts = {},
}
