return {
  "scalameta/nvim-metals",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  ft = { "scala", "sbt", "java" },

  opts = function()
    local config = require("metals").bare_config()
    config.capabilities = require("cmp_nvim_lsp").default_capabilities()
    config.on_attach = function()
      require("metals").setup_dap()
      local ok, dap = pcall(require, "dap")
      if ok and not dap.configurations.scala then
        dap.configurations.scala = {
          {
            type = "scala",
            request = "launch",
            name = "Run or Test Target",
            metals = {
              runType = "runOrTestFile",
            },
          },
          {
            type = "scala",
            request = "launch",
            name = "Test Target",
            metals = {
              runType = "testTarget",
            },
          },
          {
            type = "scala",
            request = "attach",
            name = "Attach to Localhost",
            hostName = "localhost",
            port = 5005,
            buildTarget = "root",
          },
        }
      end
    end
    return config
  end,

  config = function(plugin, config)
    local group = vim.api.nvim_create_augroup("nvim-metals", { clear = true })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = plugin.ft,
      group = group,
      callback = function()
        require("metals").initialize_or_attach(config)
      end,
    })
    vim.api.nvim_create_autocmd("BufWritePost", {
      group = group,
      pattern = "*.scala",
      callback = function(args)
        if #vim.lsp.get_clients({
          bufnr = args.buf,
          name = "metals",
        }) == 0 then
          vim.api.nvim_buf_call(args.buf, function()
            require("metals").initialize_or_attach(config)
          end)
        end
      end,
    })
  end,
}
