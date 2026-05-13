-- =====================
-- LINE NUMBERS
-- =====================
vim.opt.number = true
vim.opt.relativenumber = true

-- =====================
-- TABS / UI
-- =====================
vim.opt.showtabline = 2
vim.opt.signcolumn = "yes"   -- prevent UI shifting
vim.opt.termguicolors = true -- better colors

-- =====================
-- INDENTATION
-- =====================
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true -- use spaces
vim.opt.smartindent = true

-- =====================
-- SEARCH
-- =====================
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- =====================
-- SCROLLING
-- =====================
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- =====================
-- SPLITS
-- =====================
vim.opt.splitright = true
vim.opt.splitbelow = true

-- =====================
-- PERFORMANCE
-- =====================
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- =====================
-- MOUSE (optional but useful)
-- =====================
vim.opt.mouse = "a"

vim.opt.fillchars = { eob = " " }
