local M = {}

local function get_buf_map_opts(bufnr, desc_text)
  return { silent = true, buffer = bufnr, desc = desc_text }
end

local map = vim.keymap.set
vim.g.mapleader = "\\"

-- 清除搜索高亮
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { silent = true, desc = "Clear search highlight" })

-- 关闭窗口
map("n", "<C-q>", "<cmd>close<cr>", { silent = true, desc = "Close current window" })

-- nvim-tree 的快捷键
map("n", "<C-n>", "<cmd>NvimTreeToggle<cr>", { silent = true, desc = "Toggle NvimTree" })

-- 快捷切换窗口
map("n", "<C-h>", "<C-w>h", { silent = true, desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { silent = true, desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { silent = true, desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { silent = true, desc = "Move to right window" })

-- 重复调整缩进（仅 Visual 模式，避免劫持 Select 模式占位符）
map("x", "<", "<gv", { silent = true, desc = "Indent left and reselect" })
map("x", ">", ">gv", { silent = true, desc = "Indent right and reselect" })

-- 行首行尾（支持 Normal / Visual / Operator-pending，自然支持 dL / yL / cH 等）
map({ "n", "x", "o" }, "H", "^", { silent = true, desc = "Move to first non-blank character" })
map({ "n", "x", "o" }, "L", "$", { silent = true, desc = "Move to end of line" })

-- 分窗
map("n", "<leader>sv", "<C-w>v", { silent = true, desc = "Split window vertically" })
map("n", "<leader>sh", "<C-w>s", { silent = true, desc = "Split window horizontally" })

-- 注释
map("n", "<leader>cc", "gcc", { remap = true, silent = true, desc = "Toggle line comment" })
map("x", "<leader>cc", "gc", { remap = true, silent = true, desc = "Toggle selection comment" })

-- 函数：设置 LSP 相关的缓冲区本地快捷键
function M.setup_lsp_buffer_keymaps(bufnr, _client_name, client_supports_formatting_flag)
  local map_buf = function(mode, lhs, rhs, desc_text)
    vim.keymap.set(mode, lhs, rhs, get_buf_map_opts(bufnr, desc_text))
  end

  map_buf("n", "gd", vim.lsp.buf.definition, "LSP Go to Definition")
  map_buf("n", "K", vim.lsp.buf.hover, "LSP Hover Documentation")
  map_buf("n", "<leader>vd", vim.lsp.buf.type_definition, "LSP View Type Definition")
  map_buf("n", "gk", function()
    require("telescope.builtin").lsp_definitions({ jump_type = "never" })
  end, "Preview LSP definition")
  map_buf("n", "<leader>rn", vim.lsp.buf.rename, "LSP Rename Symbol")
  map_buf({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "LSP Code Actions")

  if client_supports_formatting_flag then
    map_buf({ "n", "x" }, "<leader>cf", function()
      vim.lsp.buf.format({ bufnr = bufnr, async = true })
    end, "LSP Format (File/Selection)")
  end
end

return M
