vim.diagnostic.config({
  severity_sort = true,
  virtual_text = true,
  float = {
    border = "rounded",
    source = "if_many",
  },
})

-- 当光标停留在某处时，自动在浮动窗口中打开诊断信息
vim.api.nvim_create_autocmd("CursorHold", {
  group = vim.api.nvim_create_augroup("UserDiagnosticFloat", { clear = true }),
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" or vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    vim.diagnostic.open_float(nil, {
      focus = false, -- 保持焦点在编辑窗口
      scope = "cursor", -- 只显示光标处的诊断
    })
  end,
})

-- 复制文本时短暂高亮提示
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("UserYankHighlight", { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

-- *.v 强制识别为 Verilog（新建空文件不会被判成 V 语言）
vim.filetype.add({
  extension = {
    v = "verilog",
  },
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
