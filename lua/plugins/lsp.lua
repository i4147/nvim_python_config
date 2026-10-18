return {
	{ "mason-org/mason.nvim", opts = {} },

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				--        "ruff",                 -- linter / formatter / LSP
				--        "ty",                   -- type checker / LSP
				--        "debugpy",              -- debug adapter
				--        "lua-language-server",  -- for editing this config
				--        "stylua",
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "saghen/blink.cmp", "mason-org/mason.nvim" },
		config = function()
			-- completion capabilities for every server
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("lua_ls", {
				settings = { Lua = { diagnostics = { globals = { "vim" } }, workspace = { checkThirdParty = false } } },
			})

			-- ty: types, hover, goto-definition, completions. Picks up ./.venv automatically.
			-- ruff: lint diagnostics + code actions (hover disabled below, ty handles it).
			vim.lsp.enable({ "ty", "ruff", "lua_ls" })

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					local client = vim.lsp.get_client_by_id(ev.data.client_id)
					if not client then
						return
					end

					if client.name == "ruff" then
						client.server_capabilities.hoverProvider = false
					end

					local function m(lhs, rhs, desc, mode)
						vim.keymap.set(mode or "n", lhs, rhs, { buffer = ev.buf, desc = desc })
					end
					m("gd", "<cmd>Telescope lsp_definitions<CR>", "Go to definition")
					m("gD", vim.lsp.buf.declaration, "Go to declaration")
					m("gy", "<cmd>Telescope lsp_type_definitions<CR>", "Go to type definition")
					m("<leader>rn", vim.lsp.buf.rename, "Rename")
					m("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
					m("<C-s>", vim.lsp.buf.signature_help, "Signature help", "i")
					-- defaults in 0.11: K hover, grr references, gri implementation, gO symbols, [d ]d

					if client:supports_method("textDocument/inlayHint") then
						m("<leader>th", function()
							vim.lsp.inlay_hint.enable(
								not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }),
								{ bufnr = ev.buf }
							)
						end, "Toggle inlay hints")
					end
				end,
			})
		end,
	},
}
