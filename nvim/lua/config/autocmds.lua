-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- 当光标停留在某处时，自动在浮动窗口中打开诊断信息
vim.api.nvim_create_autocmd({ "CursorHold" }, {
	pattern = "*",
	callback = function()
		vim.diagnostic.open_float(nil, {
			focus = false, -- 保持焦点在编辑窗口
			scope = "cursor", -- 只显示光标处的诊断
		})
	end,
})
-- *.v 强制识别为 Verilog（新建空文件不会被判成 V 语言）
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
 pattern = "*.v",
 callback = function()
   vim.bo.filetype = "verilog"
 end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  callback = function(args)
    local client = args.data and vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end

    local supports_formatting = client:supports_method("textDocument/formatting", args.buf)
      or client:supports_method("textDocument/rangeFormatting", args.buf)

    require("config.keymaps").setup_lsp_buffer_keymaps(args.buf, client.name, supports_formatting)
  end,
})
