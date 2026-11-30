return {
	{
		dir = "~/projects/lua/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { { dir = "~/projects/lua/blink.cmp" } },
		config = function()
			-- completion capabilities for every server
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			--			vim.lsp.config("lua_ls", {
			--				settings = { Lua = { diagnostics = { globals = { "vim" } }, workspace = { checkThirdParty = false } } },
			--			})

			-- ty: types, hover, goto-definition, completions. Picks up ./.venv automatically.
			-- ruff: lint diagnostics + code actions (hover disabled below, ty handles it).
			-- Uses the binaries on your PATH; only servers that are installed get enabled.
			local servers = {
				ty = "ty",
				ruff = "ruff",
				--			  lua_ls = "lua-language-server"
			}
			for name, bin in pairs(servers) do
				if vim.fn.executable(bin) == 1 then
					vim.lsp.enable(name)
				else
					vim.notify(("LSP binary not found on PATH: %s"):format(bin), vim.log.levels.WARN)
				end
			end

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