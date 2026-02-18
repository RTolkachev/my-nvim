-- Leader key: spacebar (must be set before anything else)
vim.g.mapleader = " "

-- Line numbers
vim.opt.number = true         -- show absolute line number on current line
vim.opt.relativenumber = true -- show relative numbers on other lines

-- Tabs and indentation
vim.opt.tabstop = 4       -- a tab character displays as 4 spaces wide
vim.opt.shiftwidth = 4    -- indent operations (>> or <<) shift by 4 spaces
vim.opt.expandtab = false -- press Tab inserts a real tab character (Go convention)
vim.opt.smartindent = true -- auto-indent new lines based on syntax

-- Search
vim.opt.ignorecase = true -- search is case-insensitive
vim.opt.smartcase = true  -- ...unless you type an uppercase letter
vim.opt.hlsearch = true   -- highlight all matches
vim.opt.incsearch = true  -- highlight matches as you type

-- Visual
vim.opt.termguicolors = true -- enable 24-bit color (needed for modern colorschemes)
vim.opt.signcolumn = "yes"   -- always show the sign column (prevents layout shift)
vim.opt.scrolloff = 8        -- keep 8 lines visible above/below cursor
vim.opt.cursorline = true    -- highlight the line the cursor is on
vim.opt.wrap = false         -- don't wrap long lines
vim.opt.colorcolumn = "120"  -- show vertical line at column 120

-- Splits
vim.opt.splitbelow = true -- new horizontal splits open below
vim.opt.splitright = true -- new vertical splits open to the right

-- Escape remaps
vim.keymap.set("i", "jk", "<Esc>") -- exit Insert mode
vim.keymap.set("v", "jk", "<Esc>") -- exit Visual mode
vim.keymap.set("c", "jk", "<Esc>") -- exit Command mode

-- System
vim.opt.clipboard = "unnamedplus" -- yank/paste uses system clipboard
vim.opt.undofile = true           -- persist undo history across sessions
vim.opt.swapfile = false          -- no .swp files (git handles recovery)
vim.opt.updatetime = 250          -- faster CursorHold events (useful for LSP later)
