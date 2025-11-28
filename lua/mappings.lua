require "nvchad.mappings"

local M = {}
local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
vim.keymap.set("n", "<BS>", "^", { desc = "Move to first non-blank character" })

-- Oil keymaps - using direct map calls instead of M.general
map("n", "<leader>e", function()
  require("oil").open()
end, { desc = "Open file explorer (Oil)" })

map("n", "<leader>E", function()
  require("oil").open "~"
end, { desc = "Open file explorer in HOME (Oil)" })

map("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory with Oil" })

-- Diagnostic mappings
map("n", "<leader>df", vim.diagnostic.open_float, { desc = "Show diagnostic float" })

-- Telescope diagnostics
map("n", "<leader>fd", function()
  require("telescope.builtin").diagnostics()
end, { desc = "Lists Diagnostics for all open buffers" })
map("n", "<leader>fe", "<cmd> Telescope file_browser <CR>", { desc = "Lists filebrowser" })
-- Telescope function, varaibles from treesitter
map("n", "<leader>ft", function()
  require("telescope.builtin").treesitter()
end, { desc = "Lists Diagnostics for all open buffers" })

-- Search and replace
map("n", "<leader>ss", ":s/\\v", { desc = "search and replace on line" })
map("n", "<leader>SS", ":%s/\\v", { desc = "search and replace on all lines" })

-- Move lines
map("n", "<leader>mj", ":m .+1<CR>==", { desc = "Move line down" })
map("n", "<leader>mk", ":m .-2<CR>==", { desc = "Move line up" })
map("v", "<leader>mj", ":m '>+1<CR>gv=gv", { desc = "Move Line Down in Visual Mode" })
map("v", "<leader>mk", ":m '<-2<CR>gv=gv", { desc = "Move Line Up in Visual Mode" })

M.general = {}

return M
