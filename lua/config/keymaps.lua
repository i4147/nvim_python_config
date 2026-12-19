vim.g.mapleader = " "
vim.g.maplocalleader = " "
local map = vim.keymap.set
local dap = require "dap"
map("n", "<F10>", function() require("dap").step_over() end, { desc = "Debug: step over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "Debug: step into" })
map("n", "<F12>", function() require("dap").step_out() end, { desc = "Debug: step out" })
local function show_errors() vim.diagnostic.setloclist { open = true } end
map("n", "<C-Space>", show_errors, { desc = "Buffer diagnostics" })
map("n", "<C-@>", show_errors, { desc = "Buffer diagnostics (terminal Ctrl+Space)" })
map("n", "<F5>", function() dap.continue() end, { desc = "Debug: start / continue" })
map("n", "<leader>dB", function()
  local cond = vim.fn.input "Condition: "
  if cond ~= "" then require("dap").set_breakpoint(cond) end
end, { desc = "Debug: conditional breakpoint" })
--map("n", "<leader>db", dap.toggle_breakpoint, { desc = "Debug: toggle breakpoint" })
map(
  "n",
  "<leader>dB",
  function() dap.set_breakpoint(vim.fn.input "Condition: ") end,
  { desc = "Debug: conditional breakpoint" }
)
map("n", "<leader>dq", dap.terminate, { desc = "Debug: stop" })
map("n", "<leader>dR", dap.repl.open, { desc = "Debug: REPL" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>")
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("v", "<", "<gv")
map("v", ">", ">gv")
local function debug_from_cursor()
  if dap.session() then
    dap.run_to_cursor()
    return
  end
  local key = "run_to_cursor_once"
  dap.listeners.after.event_stopped[key] = function()
    dap.listeners.after.event_stopped[key] = nil
    dap.run_to_cursor()
  end
  dap.run {
    type = "python",
    request = "launch",
    name = "Current file",
    program = vim.fn.expand "%:p",
    console = "integratedTerminal",
    justMyCode = true,
    stopOnEntry = true,
  }
end
map("n", "<leader>dr", debug_from_cursor, { desc = "Debug: start here & run to cursor" })
map("n", "<leader>dc", dap.run_to_cursor, { desc = "Debug: run to cursor" })
map("n", "<leader>tt", ":terminal<CR>", { desc = "Open terminal" })
map("n", "<leader>wq", ":wq<CR>", { desc = "Save and quit" })
map("n", "<leader>s", ":split<CR>", { noremap = true, silent = true })
map("n", "<leader>wq", ":wq<CR>", { desc = "/Save and quit" })
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Save" })
map("n", "<leader>W", "<cmd>w<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<CR>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Line diagnostics" })
--map("n", "<leader>w", ":w<CR>", { desc = "Save file" })
--map("n", "<leader>q", ":q<CR>", { desc = "Quit" })
map("n", "<leader>k", "dd", { desc = "Cut line" })
map("n", "<leader>cc", "yy", { desc = "Copy line" })
map("n", "<leader>v", "p", { desc = "Paste below" })
map("n", "<leader>V", "P", { desc = "Paste above" })
map("v", "<leader>k", "d", { desc = "Cut selection" })
map("v", "<leader>cc", "y", { desc = "Copy selection" })
map("v", "<leader>v", "p", { desc = "Paste selection" })
map("i", "<C-J>", 'copilot#Accept("\\<CR>")', {
  expr = true,
  replace_keycodes = false,
  desc = "Accept Copilot suggestion",
})
map("i", "<leader>l", "<Cmd>call copilot#Next()<CR>", { desc = "Next Copilot suggestion" })
map("i", "<leader>h", "<Cmd>call copilot#Previous()<CR>", { desc = "Previous Copilot suggestion" })
