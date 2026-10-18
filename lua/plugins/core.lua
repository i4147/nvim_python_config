return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("tokyonight-night")
		end,
	},

	{ "nvim-lualine/lualine.nvim", event = "VeryLazy", opts = { options = { globalstatus = true } } },

	{ "lewis6991/gitsigns.nvim", event = { "BufReadPre", "BufNewFile" }, opts = {} },

	{ "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			spec = {
				{ "<leader>s", group = "search" },
				{ "<leader>d", group = "debug" },
				{ "<leader>c", group = "code" },
				{ "<leader>t", group = "toggle" },
			},
		},
	},

	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>sf", "<cmd>Telescope find_files<CR>", desc = "Files" },
			{ "<leader>sg", "<cmd>Telescope live_grep<CR>", desc = "Grep" },
			{ "<leader>sb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
			{ "<leader>sh", "<cmd>Telescope help_tags<CR>", desc = "Help" },
			{ "<leader>sd", "<cmd>Telescope diagnostics<CR>", desc = "Diagnostics" },
			{ "<leader>ss", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Document symbols" },
			{ "<leader>sS", "<cmd>Telescope lsp_dynamic_workspace_symbols<CR>", desc = "Workspace symbols" },
		},
	},

	-- Treesitter (main branch: requires Neovim 0.11+ and the `tree-sitter` CLI)
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({
				"python",
				"lua",
				"vim",
				"vimdoc",
				"markdown",
				"markdown_inline",
				"toml",
				"yaml",
				"json",
				"bash",
				"regex",
				"rst",
			})
			vim.api.nvim_create_autocmd("FileType", {
				callback = function(ev)
					pcall(vim.treesitter.start, ev.buf)
				end,
			})
		end,
	},
}
