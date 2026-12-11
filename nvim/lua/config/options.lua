-- Hint: use `:h <option>` to figure out the meaning if needed
local opt = vim.opt

-- Defer system clipboard detection to avoid blocking startup
vim.schedule(function()
  opt.clipboard = "unnamedplus"
end)

opt.completeopt = { "menu", "menuone", "noinsert", "noselect" }
opt.mouse = "" -- disable mouse support in Neovim
opt.undofile = true -- persist undo history across sessions
opt.confirm = true -- prompt to save changes before exiting modified buffers

-- Indentation
opt.tabstop = 2 -- number of visual spaces per TAB
opt.softtabstop = 2 -- number of spaces for <Tab>/<BS> in Insert mode
opt.shiftwidth = 2 -- number of spaces for each step of (auto)indent
opt.expandtab = true -- insert spaces instead of literal TABs

-- UI
opt.number = true -- show absolute line number on current line
opt.relativenumber = true -- show relative line numbers on other lines
opt.cursorline = true -- highlight the current cursor line
opt.signcolumn = "yes" -- always show sign column to prevent text shifting
opt.scrolloff = 4 -- keep at least 4 lines visible above/below cursor
opt.splitbelow = true -- open new horizontal splits below
opt.splitright = true -- open new vertical splits to the right
opt.termguicolors = true -- enable 24-bit RGB colors in the TUI
opt.showmode = false -- hide mode text (shown in statusline)

-- Searching
opt.ignorecase = true -- ignore case in searches by default
opt.smartcase = true -- make search case-sensitive when uppercase letters are used

-- Timing
opt.updatetime = 300 -- faster CursorHold and swapfile writes (ms)
