return {
  {
    "nvim-neotest/neotest",
    --		optional = true,
    dependencies = { "nvim-neotest/neotest-python" },
    opts = {
      adapters = {
        ["neotest-python"] = { runner = "pytest" },
      },
    },
    keys = {
      {
        "<leader>tt",
        function() require("neotest").run.run() end,
        desc = "Test: nearest",
      },
      {
        "<leader>tf",
        function() require("neotest").run.run(vim.fn.expand "%") end,
        desc = "Test: file",
      },
      {
        "<leader>ts",
        function() require("neotest").summary.toggle() end,
        desc = "Test: summary",
      },
    },
  },
}
