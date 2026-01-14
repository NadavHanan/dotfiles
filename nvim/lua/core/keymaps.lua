local vim = vim
-- Set leader key to space
vim.g.mapleader = " "
-- keymap func
local map = function(keys, func, desc, mode)
  mode = mode or "n"
  desc = desc or ""
  vim.keymap.set(mode, keys, func, { desc = desc })
end

-- Telescope
local telescope = require("telescope.builtin")
map("<leader>ff", telescope.find_files, "[f]ind [F]iles") -- fuzzy find files in project
map("<leader>fh", telescope.help_tags, "[f]ind [H]elp")
map("<leader>fk", telescope.keymaps, "[f]ind [K]eymaps")
map("<leader>f", telescope.builtin, "[f]ind telescope")
map("<leader>fo", telescope.treesitter, "[f]ind object")
map("<leader>/", function()
  telescope.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
    winblend = 10,
    previewer = false,
  }))
end, "[/] Fuzzily search in current buffer")

-- LSP
map("<leader>gg", "<cmd>lua vim.lsp.buf.hover()<CR>")
map("<leader>gd", "<cmd>lua vim.lsp.buf.definition()<CR>")
map("<leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")
map("<leader>gr", "<cmd>lua vim.lsp.buf.references()<CR>")

-- Clear highlights on search when pressing <Esc> in normal mode
map("<Esc>", "<cmd>nohlsearch<CR>")

-- navigation
map("<leader>j", "<C-d>zz", "down")
map("<leader>k", "<C-u>zz", "up")

--  Use CTRL+<hjkl> to switch between windows
map("<C-h>", "<C-w><C-h>", "Move focus to the left window")
map("<C-l>", "<C-w><C-l>", "Move focus to the right window")
map("<C-j>", "<C-w><C-j>", "Move focus to the lower window")
map("<C-k>", "<C-w><C-k>", "Move focus to the upper window")

-- :normal
map("<leader>n", ":norm ", "normal command", "v")

-- oil
map("-", "<CMD>Oil<CR>", "open perent dir with oil")

-- run file
map("<leader>r", function()
  if vim.bo.filetype == "python" then
    vim.cmd("write")
    vim.cmd("UVRunFile")
  elseif vim.bo.filetype == "cpp" then
    vim.cmd("write")
    local file = vim.fn.expand("%:p")   -- full path to source file
    local output = vim.fn.expand("%:p:r") -- full path without extension
    local cmd = string.format("g++ '%s' -o '%s' && '%s'", file, output, output)
    vim.cmd("botright 10new")
    vim.cmd("startinsert")
    vim.cmd("term " .. cmd)
  end
end, "save and run")

map("<leader>r", function()
  if vim.bo.filetype == "python" then
    vim.cmd("UVRunSelection")
  end
end, "save and run with uv", "v")

-- "https://menisadi.github.io/hebneovim/"
-- Defining the different cursors in a table
local guicursor_ltr = table.concat({
  "n-v-c:block",  -- normal/visual/cmdline: block
  "i-ci-ve:ver25", -- insert/insert-cmd/visual-exclude: vertical bar (steady)
  "r-cr:hor20",   -- replace modes: underline
  "o:hor50",      -- operator-pending
}, ",")

local guicursor_rtl = table.concat({
  "n-v-c:block",  -- normal/visual/cmdline: block
  "i-ci-ve:hor20", -- insert becomes underline (steady) for RTL
  "r-cr:hor20",
  "o:hor50",
}, ",")

-- Default to LTR cursor shapes
vim.o.guicursor = guicursor_ltr
vim.b.completion = true
map("<leader>h", function()
  if not vim.b.hebrew_mode_enabled then
    vim.opt_local.keymap = "hebrew"
    vim.opt_local.iminsert = 1
    vim.opt_local.imsearch = 1
    vim.opt_local.rightleft = true
    vim.b.hebrew_mode_enabled = true
    vim.o.guicursor = guicursor_rtl
    vim.b.completion = false
    vim.notify("Hebrew mode: ON")
  else
    vim.opt_local.keymap = ""
    vim.opt_local.iminsert = 0
    vim.opt_local.imsearch = 0
    vim.opt_local.rightleft = false
    vim.b.hebrew_mode_enabled = false
    vim.o.guicursor = guicursor_ltr
    vim.b.completion = true
    vim.notify("Hebrew mode: OFF")
  end
end)
