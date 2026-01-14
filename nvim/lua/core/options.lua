local opt = vim.opt

-- Line Numbers
opt.number = true
opt.relativenumber = true

-- Session Management
-- opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- Tabs & Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
vim.bo.softtabstop = 2

-- Search Settings
opt.ignorecase = true
opt.smartcase = true

-- Cursor Line
opt.cursorline = true

-- Appearance
opt.termguicolors = true
opt.background = "dark"
-- opt.signcolumn = "yes"
opt.showmode = false
vim.diagnostic.config({
  float = { border = "rounded" }, -- add border to diagnostic popups
})

-- Backspace
opt.backspace = "indent,eol,start"

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Split Windows
opt.splitright = true
opt.splitbelow = true

-- Consider - as part of keyword
opt.iskeyword:append("-")

opt.mouse = "a"

-- Folding
opt.foldlevel = 20
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()" -- Utilize Treesitter folds

-- opt.inccommand = "Split"
opt.list = true
opt.listchars = { trail = "·", nbsp = "␣" }

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- recognize .lyx as .tex
vim.filetype.add({
  extension = {
    lyx = "tex",
  },
})

-- typst autopair
local Rule = require("nvim-autopairs.rule")
local npairs = require("nvim-autopairs")
npairs.add_rule(Rule("$", "$", "typst"))
npairs.add_rule(Rule("$ ", " ", "typst"))

vim.api.nvim_create_user_command("BlkBg", function()
  vim.api.nvim_set_hl(0, "Normal", { bg = "#000000" })
  vim.api.nvim_set_option_value("cursorline", false, {})
end, {})

-- autoset background
if vim.env.TMUX then
  vim.cmd("BlkBg")
end
