local map = vim.keymap.set
-- Leader
vim.g.mapleader = " "

-- helper
local function cmd(c)
  return "<cmd>" .. c .. "<cr>"
end

-- =====================
-- BASIC
-- =====================
map("n", "<leader>q", cmd("q"), { desc = "Quit" })
map("n", "<leader>w", cmd("w"), { desc = "Save" })

-- =====================
-- FILE / EXPLORER
-- =====================
map("n", "<leader>e", cmd("Neotree toggle"), { desc = "Explorer" })

-- =====================
-- SEARCH (Telescope)
-- =====================
local telescope = require("telescope.builtin")

map("n", "<leader>ff", telescope.find_files, { desc = "Find Files" })
map("n", "<leader>fg", telescope.live_grep, { desc = "Live Grep" })
map("n", "<leader>fb", telescope.buffers, { desc = "Buffers" })
map("n", "<leader>fh", telescope.help_tags, { desc = "Help Tags" })

-- =====================
-- LSP
-- =====================
local lsp = vim.lsp.buf

map("n", "gd", lsp.definition, { desc = "Goto Definition" })
map("n", "gr", lsp.references, { desc = "References" })
map("n", "K", lsp.hover, { desc = "Hover Docs" })

map("n", "<leader>rn", lsp.rename, { desc = "Rename" })
map("n", "<leader>ca", lsp.code_action, { desc = "Code Action" })

-- =====================
-- DIAGNOSTICS
-- =====================
local diag = vim.diagnostic

map("n", "<leader>dd", diag.open_float, { desc = "Line Diagnostics" })
map("n", "<leader>dn", diag.goto_next, { desc = "Next Diagnostic" })
map("n", "<leader>dp", diag.goto_prev, { desc = "Prev Diagnostic" })

-- =====================
-- FORMAT
-- =====================
map("n", "<leader>cf", function()
  require("conform").format({ async = true })
end, { desc = "Format File" })

-- =====================
-- UI / NAVIGATION
-- =====================
map("n", "<leader>o", cmd("Outline"), { desc = "Outline" })

map("n", "<leader>;", function()
  require("dropbar.api").pick()
end, { desc = "Symbols" })

-- =====================
-- TABS (tabby.nvim)
-- =====================
-- ===================== TABS (FAST NAVIGATION)
-- =====================

-- create / close
map("n", "<leader>tn", cmd("tabnew"), { desc = "New Tab" })
map("n", "<leader>tc", cmd("tabclose"), { desc = "Close Tab" })
map("n", "<leader>to", cmd("tabonly"), { desc = "Only Tab" })

-- 🔥 EASY NAV (like you want)
map("n", "L", cmd("tabnext"), { desc = "Next Tab" })
map("n", "H", cmd("tabprevious"), { desc = "Prev Tab" })

-- optional vertical logic (not really needed but included)
map("n", "J", "5gt", { desc = "Jump Tabs Forward" })
map("n", "K", "5gT", { desc = "Jump Tabs Backward" })

-- direct jump
map("n", "<leader>1", "1gt", { desc = "Tab 1" })
map("n", "<leader>2", "2gt", { desc = "Tab 2" })
map("n", "<leader>3", "3gt", { desc = "Tab 3" })
map("n", "<leader>4", "4gt", { desc = "Tab 4" })

-- =====================
-- MOVE BUFFER BETWEEN TABS
-- =====================
map("n", "<leader>tm", function()
  local buf = vim.api.nvim_get_current_buf()
  vim.cmd("tabnew")
  vim.api.nvim_win_set_buf(0, buf)
end, { desc = "Move Buffer → New Tab" })

map("n", "<leader>t]", function()
  local buf = vim.api.nvim_get_current_buf()
  vim.cmd("tabnext")
  vim.api.nvim_win_set_buf(0, buf)
end, { desc = "Move Buffer → Next Tab" })

map("n", "<leader>t[", function()
  local buf = vim.api.nvim_get_current_buf()
  vim.cmd("tabprevious")
  vim.api.nvim_win_set_buf(0, buf)
end, { desc = "Move Buffer → Prev Tab" })

-- =====================
-- SYSTEM
-- =====================
map("n", "<leader>m", cmd("Mason"), { desc = "Mason" })
map("n", "<leader>l", cmd("Lazy"), { desc = "Lazy" })

-- =====================
-- SPLITS (WINDOWS)
-- =====================

-- create splits
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Vertical Split" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Horizontal Split" })

-- close split
map("n", "<leader>sc", "<cmd>close<cr>", { desc = "Close Split" })

-- equalize (you already have auto, but manual is useful)
map("n", "<leader>se", "<cmd>wincmd =<cr>", { desc = "Equalize Splits" })

local wk = require("which-key")

wk.add({
  -- Mode Normal, Visual (x), dan Operator-pending (o)
  { "s",     function() require("flash").jump() end,              desc = "Flash",               mode = { "n", "x", "o" } },
  { "S",     function() require("flash").treesitter() end,        desc = "Flash Treesitter",    mode = { "n", "x", "o" } },

  -- Mode Operator-pending saja (o)
  { "r",     function() require("flash").remote() end,            desc = "Remote Flash",        mode = "o" },

  -- Mode Operator-pending (o) dan Visual (x)
  { "R",     function() require("flash").treesitter_search() end, desc = "Treesitter Search",   mode = { "o", "x" } },

  -- Mode Command-line (c)
  { "<c-s>", function() require("flash").toggle() end,            desc = "Toggle Flash Search", mode = "c" },
})
