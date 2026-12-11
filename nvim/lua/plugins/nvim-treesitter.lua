return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")

    local desired = {
      "c", "lua", "vim", "python",
      "make", "systemverilog", "bash", "scala",
    }
    local installed = {}
    for _, lang in ipairs(ts.get_installed("parsers")) do
      installed[lang] = true
    end
    local missing = vim.tbl_filter(function(lang)
      return not installed[lang]
    end, desired)
    if #missing > 0 then
      ts.install(missing)
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("UserTreesitterStart", { clear = true }),
      callback = function(args)
        if vim.bo[args.buf].buftype ~= "" then
          return
        end
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
          return
        end
        local ok, loaded = pcall(vim.treesitter.language.add, lang)
        if ok and loaded then
          pcall(vim.treesitter.start, args.buf, lang)
        end
      end,
    })
  end,
}

