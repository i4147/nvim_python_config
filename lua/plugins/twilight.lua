return {
	{ name = "twilight.nvim", dir = "~/projects/lua/twilight.nvim" },
	cmd = { "Twilight", "TwilightEnable", "TwilightDisable" },
	opts = {
		dimming = {
			alpha = 0.35,
			color = { "Normal", "#fefefe" },
			term_bg = "#131311",
			inactive = true,
		},
		context = 10,
		treesitter = true,
		expand = {
			"function",
			"method",
			"table",
			"if_statement",
			"for_statement",
			"while_statement",
			"with_statement",
			"try_statement",
			"except_clause",
		},
	},
}
