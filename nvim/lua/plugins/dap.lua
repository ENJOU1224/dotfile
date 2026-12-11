return {
  "mfussenegger/nvim-dap",
  lazy = true,
  keys = {
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "DAP Toggle Breakpoint" },
    { "<leader>dc", function() require("dap").continue() end, desc = "DAP Continue" },
    { "<leader>do", function() require("dap").step_over() end, desc = "DAP Step Over" },
    { "<leader>di", function() require("dap").step_into() end, desc = "DAP Step Into" },
    { "<leader>dO", function() require("dap").step_out() end, desc = "DAP Step Out" },
    { "<leader>dr", function() require("dap").repl.open() end, desc = "DAP Open REPL" },
  },
}
