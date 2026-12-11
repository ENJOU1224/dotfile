return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    local bufferline = require("bufferline")
    bufferline.setup({
      options = {
        mode = "tabs",
        style_preset = bufferline.style_preset.minimal,
        diagnostics = "nvim_lsp",
        indicator = {
          style = "underline",
        },
        modified_icon = "● ",
        left_trunc_marker = " ",
        right_trunc_marker = " ",
        offsets = {
          {
            filetype = "NvimTree",
            text = "文件管理器",
            text_align = "left",
            separator = true,
          },
        },
        color_icons = true,
        custom_filter = function(buf_number)
          return vim.bo[buf_number].filetype ~= "NvimTree"
        end,
        show_buffer_icons = true,
        show_buffer_close_icons = false,
        show_close_icon = false,
        show_tab_indicators = false,
      },
    })
  end,
}
