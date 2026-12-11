return {
  "L3MON4D3/LuaSnip",
  event = "InsertEnter",
  version = "v2.*",
  dependencies = { "rafamadriz/friendly-snippets" },
  -- install jsregexp (optional!).
  build = "make install_jsregexp",
  config = function()
    local ls = require("luasnip")
    ls.config.set_config({
      history = true,
      region_check_events = "InsertEnter",
      delete_check_events = "TextChanged",
    })
    require("luasnip.loaders.from_vscode").lazy_load()

    vim.keymap.set({ "i", "s" }, "<C-j>", function()
      return ls.expand_or_jumpable() and "<Cmd>lua require('luasnip').expand_or_jump()<CR>" or "<C-j>"
    end, { expr = true, silent = true, desc = "LuaSnip expand or jump forward" })

    vim.keymap.set({ "i", "s" }, "<C-k>", function()
      return ls.jumpable(-1) and "<Cmd>lua require('luasnip').jump(-1)<CR>" or "<C-k>"
    end, { expr = true, silent = true, desc = "LuaSnip jump backward" })

    vim.keymap.set({ "i", "s" }, "<M-e>", function()
      return ls.choice_active() and "<Cmd>lua require('luasnip').change_choice(1)<CR>" or "<M-e>"
    end, { expr = true, silent = true, desc = "LuaSnip next choice" })
  end,
}
