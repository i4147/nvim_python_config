return {

	{
		"Mofigul/vscode.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			local c = require("vscode.colors").get_colors()
			require("vscode").setup({
				transparent = true,
				italic_comments = true,
				italic_inlayhints = true,
				underline_links = true,
				disable_nvimtree_bg = true,
				terminal_colors = true,
				color_overrides = {

					d_gray_70 = "#DEDEDE",
					vscLineNumber = "#FEFEFE",
				},
				group_overrides = {
					Cursor = { fg = c.d_blue_20, bg = c.d_green_70, bold = true },
				},
			})

			vim.cmd.colorscheme("vscode")
		end,
	},

	{
		"akinsho/bufferline.nvim",
		lazy = false,

		require("bufferline").setup({
			options = {
				buffer_close_icon = "",
				close_command = "bdelete %d",
				close_icon = "",
				indicator = {
					style = "icon",
					icon = " ",
				},
				left_trunc_marker = "",
				modified_icon = "●",
				offsets = { { filetype = "NvimTree", text = "EXPLORER", text_align = "center" } },
				right_mouse_command = "bdelete! %d",
				right_trunc_marker = "",
				show_close_icon = false,
				show_tab_indicators = true,
			},
			highlights = {
				fill = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "StatusLineNC" },
				},
				background = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "StatusLine" },
				},
				buffer_visible = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "Normal" },
				},
				buffer_selected = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "Normal" },
				},
				separator = {
					fg = { attribute = "bg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "StatusLine" },
				},
				separator_selected = {
					fg = { attribute = "fg", highlight = "Special" },
					bg = { attribute = "bg", highlight = "Normal" },
				},
				separator_visible = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "StatusLineNC" },
				},
				close_button = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "StatusLine" },
				},
				close_button_selected = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "Normal" },
				},
				close_button_visible = {
					fg = { attribute = "fg", highlight = "Normal" },
					bg = { attribute = "bg", highlight = "Normal" },
				},
			},
		}),
	},

	{
		"nvim-lualine/lualine.nvim",
		lazy = false,
		--    require("lualine").setup {
		--      options = { theme = "vscode", },
		--    },
		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = "vscode",
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = {},
					winbar = {},
				},
				ignore_focus = {},
				always_divide_middle = true,
				always_show_tabline = true,
				globalstatus = false,
				refresh = {
					statusline = 1000,
					tabline = 1000,
					winbar = 1000,
					refresh_time = 16, -- ~60fps
					events = {
						"WinEnter",
						"BufEnter",
						"BufWritePost",
						"SessionLoadPost",
						"FileChangedShellPost",
						"VimResized",
						"Filetype",
						"CursorMoved",
						"CursorMovedI",
						"ModeChanged",
					},
				},
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = { "encoding", "fileformat", "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			tabline = {},
			winbar = {},
			inactive_winbar = {},
			extensions = {},
		}),
	},

	{
		"LazyVim/LazyVim",
		opts = { colorscheme = "vscode" },
	},
}
