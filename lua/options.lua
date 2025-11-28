require "nvchad.options"

local o = vim.o
local opt = vim.opt
o.cursorlineopt = "both" -- to enable cursorline!
o.relativenumber = true
opt.spell = false
opt.wrap = true
opt.scrolloff = 10
opt.textwidth = 80
opt.wrapmargin = 10
opt.linebreak = true
opt.termguicolors = true
