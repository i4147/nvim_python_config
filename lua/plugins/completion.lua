return {
	{
		dir = "~/projects/lua/blink.cmp",
		event = "InsertEnter",
		dependencies = {
			{ dir = "~/projects/lua/friendly-snippets", name = "friendly-snippets" },
			{ dir = "~/projects/lua/LuaSnip", name = "LuaSnip" },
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