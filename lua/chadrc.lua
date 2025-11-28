-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "ayu_dark",

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

M.nvdash = {
  load_on_startup = true,
  header = {
    " ███╗   ██╗██╗   ██╗ ██████╗██╗  ██╗ █████╗ ██████╗ ",
    " ████╗  ██║██║   ██║██╔════╝██║  ██║██╔══██╗██╔══██╗",
    " ██╔██╗ ██║██║   ██║██║     ███████║███████║██║  ██║",
    " ██║╚██╗██║╚██╗ ██╔╝██║     ██╔══██║██╔══██║██║  ██║",
    " ██║ ╚████║ ╚████╔╝ ╚██████╗██║  ██║██║  ██║██████╔╝",
    " ╚═╝  ╚═══╝  ╚═══╝   ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═════╝ ",
  },
}
M.ui = {
  cmp = {
    style = "flat_dark",
  },
  tabufline = {
    lazyload = false,
  },
  telescope = {
    style = "bordered",
  },
  transparency_mode = false,
  statusline = {
    theme = "default",
    separator_style = "arrow",
    order = { "file", "git", "%=", "mode", "%=", "lsp_msg", "%=", "lsp", "cwd" },
  },
}
M.highlights = {
  override = {
    Cursor = { bg = "#66ff66", fg = "#000000" },
  },
}

M.options = {
  shiftwidth = 4,
}

return M
