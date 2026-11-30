return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		event = "InsertEnter",
		dependencies = {
			{ "friendly-snippets", name = "friendly-snippets", dir = "~/projects/lua/friendly-snippets" },
			{ "LuaSnip", name = "LuaSnip", dir = "~/projects/lua/LuaSnip" },
		},
		opts = {
			keymap = { preset = "enter" }, -- <CR> accept, <C-n>/<C-p> navigate, <C-space> menu/docs
			appearance = { nerd_font_variant = "mono" },
			completion = {
				documentation = { auto_show = true, auto_show_delay_ms = 200 },
				list = { selection = { preselect = true, auto_insert = false } },
			},
			signature = { enabled = true },
			sources = { default = { "lsp", "path", "snippets", "buffer" } },
			fuzzy = { implementation = "prefer_rust_with_warning" },
		},
	},
}
