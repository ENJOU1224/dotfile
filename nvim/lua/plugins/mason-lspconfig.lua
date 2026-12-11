-- plugins/mason-lspconfig.lua
return {
  "mason-org/mason-lspconfig.nvim",
  opts = {
    ensure_installed = {
      "bashls",
      "clangd",
      "lua_ls",
      "markdown_oxide",
      "pyright",
      "svlangserver",
    },
    automatic_enable = {
      exclude = { "metals", "stylua", "verible" },
    },
  },
  dependencies = {
    "mason-org/mason.nvim",
    "neovim/nvim-lspconfig",
  },
}
