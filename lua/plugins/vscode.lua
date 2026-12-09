return {
	{
		name = "vscode",
		dir = "~/projects/lua/vscode.nvim",
		lazy = false, -- load early so the colorscheme is available
		priority = 1000, -- before other plugins
		config = function()
			require("vscode").setup({
				-- Optional: pick a style. "dark" | "light" | "deep"
				style = "dark",
				transparent = false,
				italic_comments = true,
				-- Uncomment to override specific groups:
				-- color_overrides = {
				--   vscLineNumber = "#FF0000",
				-- },
				-- group_overrides = {
				--   CursorLine = { bg = "#2a2a2a" },
				-- },
			})
			vim.cmd.colorscheme("vscode")
		end,
	},
}
