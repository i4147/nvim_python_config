return {
  "mfussenegger/nvim-dap",
  dependencies = {
    "rcarriga/nvim-dap-ui",          -- Provides a nice visual layout (variables, watch, stacks)
    "mfussenegger/nvim-dap-python",   -- Python extension for nvim-dap
    "nvim-neotest/nvim-nio",          -- Required dependency for dap-ui
  },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")
    
    dapui.setup()
    
    -- Point to your system python or virtualenv python executable
    require("dap-python").setup("python3") 

    -- Automatically open/close dap-ui windows during debugging sessions
    dap.listeners.before.attach.dapui_config = function() dapui.open() end
    dap.listeners.before.event_initialized.dapui_config = function() dapui.open() end
    dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
    dap.listeners.before.event_exited.dapui_config = function() dapui.close() end
  end
}
