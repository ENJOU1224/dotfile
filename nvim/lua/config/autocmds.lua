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

    require("config.keymaps").setup_lsp_buffer_keymaps(args.buf)
  end,
})

-- Makefile 里支持 gf / <C-w>f / <C-w>gf 自动展开 $(VAR) / ${VAR} / $VAR
local function expand_make_vars(str, bufnr)
  local vars = {}
  for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)) do
    local k, v = line:match("^%s*([A-Za-z0-9_]+)%s*[:+?]?=%s*(.-)%s*$")
    if k and v then
      v = v:gsub("%s+#.*$", "")
      vars[k] = v
    end
  end

  local function lookup(name)
    return vars[name] or vim.env[name]
  end

  local res = str
  for _ = 1, 5 do
    local next_res = res
      :gsub("%$%(([%w_]+)%)", function(name)
        return lookup(name) or ("$(" .. name .. ")")
      end)
      :gsub("%${([%w_]+)}", function(name)
        return lookup(name) or ("${" .. name .. "}")
      end)
      :gsub("%$([%w_]+)", function(name)
        return lookup(name) or ("$" .. name)
      end)
    if next_res == res then
      break
    end
    res = next_res
  end
  return res
end

local function make_goto_file(open_cmd)
  local raw = vim.fn.expand("<cWORD>")
  raw = raw:gsub("^[A-Za-z0-9_]+[:+?]?=", "")
  raw = raw:gsub("^[\"']+", ""):gsub("[\"',;:]+$", "")
  if not raw:find("%(", 1, true) then
    raw = raw:gsub("%)+$", "")
  end

  local target = expand_make_vars(raw, 0)
  if target ~= "" and not target:match("^/") and not target:match("^~") then
    local candidate = vim.fn.expand("%:p:h") .. "/" .. target
    if vim.fn.filereadable(candidate) == 1 or vim.fn.isdirectory(candidate) == 1 then
      target = candidate
    end
  end
  target = vim.fn.expand(target)

  if vim.fn.filereadable(target) == 1 or vim.fn.isdirectory(target) == 1 then
    vim.cmd(open_cmd .. " " .. vim.fn.fnameescape(target))
  else
    vim.notify("Makefile gf 找不到文件: " .. target, vim.log.levels.WARN)
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserMakeGotoFile", { clear = true }),
  pattern = "make",
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }
    vim.keymap.set("n", "gf", function()
      make_goto_file("edit")
    end, vim.tbl_extend("force", opts, { desc = "Makefile go to file" }))
    vim.keymap.set("n", "<C-w>f", function()
      make_goto_file("split")
    end, vim.tbl_extend("force", opts, { desc = "Makefile split file" }))
    vim.keymap.set("n", "<C-w>gf", function()
      make_goto_file("tabedit")
    end, vim.tbl_extend("force", opts, { desc = "Makefile tabedit file" }))
  end,
})
