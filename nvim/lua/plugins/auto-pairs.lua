return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  dependencies = {
    "hrsh7th/nvim-cmp",
  },
  config = function()
    local npairs = require("nvim-autopairs")
    npairs.setup({
      check_ts = true,
    })

    local cmp_autopairs = require("nvim-autopairs.completion.cmp")
    local cmp = require("cmp")
    cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

    vim.keymap.set("i", "<C-l>", function()
      local col = vim.fn.col(".")
      local line = vim.fn.getline(".")
      local next_char = line:sub(col, col)

      if next_char:match("[%)%]%}\"'`>]") then
        return "<C-g>U<Right>"
      end

      return ""
    end, { expr = true, silent = true, desc = "Jump over closing delimiter" })
  end,
}
