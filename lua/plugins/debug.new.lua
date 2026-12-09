return {
	{
		"nvim-dap",
		dir = "~/projects/lua/nvim-dap",
		dependencies = {
			{ "nvim-dap-ui", dir = "~/projects/lua/nvim-dap-ui" },
			{ "nvim-nio", dir = "~/projects/lua/nvim-nio" },
			{ "nvim-dap-virtual-text", dir = "~/projects/lua/nvim-dap-virtual-text" },
			{ "nvim-dap-python", dir = "~/projects/lua/nvim-dap-python" },
		},
		keys = {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "Debug: continue",
			},
			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Debug: step over",
			},
			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "Debug: step into",
			},
			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "Debug: step out",
			},
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Toggle breakpoint",
			},
			{
				"<leader>dB",
				function()
					require("dap").set_breakpoint(vim.fn.input("Condition: "))
				end,
				desc = "Conditional breakpoint",
			},
			{
				"<leader>dc",
				function()
					require("dap").continue()
				end,
				desc = "Continue / start",
			},
			{
				"<leader>dn",
				function()
					require("dap").step_over()
				end,
				desc = "Step over",
			},
			{
				"<leader>di",
				function()
					require("dap").step_into()
				end,
				desc = "Step into",
			},
			{
				"<leader>do",
				function()
					require("dap").step_out()
				end,
				desc = "Step out",
			},
			{
				"<leader>dl",
				function()
					require("dap").run_last()
				end,
				desc = "Run last",
			},
			{
				"<leader>dr",
				function()
					require("dap").repl.toggle()
				end,
				desc = "REPL",
			},
			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Terminate",
			},
			{
				"<leader>du",
				function()
					require("dapui").toggle()
				end,
				desc = "Toggle UI",
			},
			{
				"<leader>de",
				function()
					require("dapui").eval()
				end,
				desc = "Eval",
				mode = { "n", "v" },
			},
			{
				"<leader>dm",
				function()
					require("dap-python").test_method()
				end,
				desc = "Debug test method",
				ft = "python",
			},
			{
				"<leader>dC",
				function()
					require("dap-python").test_class()
				end,
				desc = "Debug test class",
				ft = "python",
			},
			{
				"<leader>ds",
				function()
					require("dap-python").debug_selection()
				end,
				desc = "Debug selection",
				ft = "python",
				mode = "v",
			},
		},
		config = function()
			local dap, dapui = require("dap"), require("dapui")
			dapui.setup()
			require("nvim-dap-virtual-text").setup({})

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end

			vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapStopped", { text = "▶", texthl = "DiagnosticOk", linehl = "Visual" })

			-- debugpy: prefer a `debugpy-adapter` on PATH, else `uv` (runs debugpy on demand),
			-- else system python3 (needs `pip install debugpy`). Project venv is used for the debuggee.
			if vim.fn.executable("debugpy-adapter") == 1 then
				require("dap-python").setup("debugpy-adapter")
			elseif vim.fn.executable("uv") == 1 then
				require("dap-python").setup("uv")
			else
				require("dap-python").setup("python3")
			end
		end,
	},
}
