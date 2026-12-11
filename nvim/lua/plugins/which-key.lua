return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    spec = {
      { "<leader>c", group = "Code / Comment", mode = { "n", "x" } },
      { "<leader>d", group = "Debug (DAP)" },
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>h", group = "Git Hunk", mode = { "n", "x" } },
      { "<leader>m", group = "Markdown" },
      { "<leader>r", group = "Rename" },
      { "<leader>s", group = "Split Window" },
      { "<leader>v", group = "View / Type" },
      { "<leader>x", group = "Trouble / Diagnostics" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
