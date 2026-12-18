-- ~/.config/nvim/lua/plugins/completion.lua
local CONFIG = require("config.switches")
return {
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			{ "LuaSnip", dir = "~/projects/lua/LuaSnip" },
			--			"L3MON4D3/LuaSnip",
			{ "rafamadriz/friendly-snippets" },
			{ "garymjr/nvim-snippets" },
		},
		enabled = CONFIG.completion == "cmp",
		opts = function(_, opts)
			local cmp = require("cmp")
			opts.snippet = {
				expand = function(args)
					vim.snippet.expand(args.body)
				end,
			}
			opts.mapping = cmp.mapping.preset.insert({
				["<C-n>"] = cmp.mapping.select_next_item(),
				["<C-p>"] = cmp.mapping.select_prev_item(),
				["<C-e>"] = cmp.mapping.abort(),
				["<CR>"] = cmp.mapping.confirm({ select = false }),
				["<Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_next_item()
					else
						fallback()
					end
				end, { "i", "s" }),
				["<S-Tab>"] = cmp.mapping(function(fallback)
					if cmp.visible() then
						cmp.select_prev_item()
					else
						fallback()
					end
				end, { "i", "s" }),
				["<C-Space>"] = cmp.mapping.complete(),
			})
			opts.sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "path" },
				{ name = "buffer" },
			})
			return opts
		end,
		config = function(_, opts)
			local cmp = require("cmp")
			cmp.setup(opts)
			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
			})
			cmp.setup.cmdline("/", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = { { name = "buffer" } },
			})
		end,
	},

	{
		"blink.cmp",
		dir = "~/projects/lua/blink.cmp",
		dependencies = {
			--			"L3MON4D3/LuaSnip",
			{ "LuaSnip", dir = "~/projects/lua/LuaSnip" },

			{ "rafamadriz/friendly-snippets" },
			{ "garymjr/nvim-snippets" },
		},
		--		dependencies = {
		--			{ "LuaSnip", dir = "~/projects/lua/LuaSnip", lazy = true },
		--			{ "friendly-snippets", dir = "~/projects/lua/friendly-snippets", lazy = true },
		--		},
		enabled = CONFIG.completion == "blink",
		opts = function(_, opts)
			opts.keymap = { preset = "default" }
			opts.completion = vim.tbl_deep_extend("force", opts.completion or {}, {
				documentation = { auto_show = true },
			})
			opts.sources = opts.sources or {}
			opts.sources.default = { "lsp", "path", "buffer" }
			opts.cmdline = { enabled = true }
			return opts
		end,
	},

	--	{
	--		"LuaSnip",
	--		name="LuaSnip",
	--		dir="~/projects/lua/LuaSnip",
	--		dependencies = {
	--			"rafamadriz/friendly-snippets",
	--			"garymjr/nvim-snippets",
	--		},
	--		config = function()
	--			require("LuaSnip.loaders.from_vscode").lazy_load()
	--				exclude = { "javascript" },
	--			}
	--		end,
	--	},
}
