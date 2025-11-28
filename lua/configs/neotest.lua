local neotest = require "neotest"

neotest.setup {
  adapters = {
    require("neotest-vim-test")({
      ignore_file_types = { "python", "lua", "javascript", "typescript" },
    }),
  },
  diagnostic = {
    enabled = true,
  },
  status = {
    virtual_text = true,
    signs = true,
  },
  summary = {
    follow = true,
    mappings = {
      jumpto = "<CR>",
      expand = "o",
      output = "O",
    },
  },
  output = {
    open_on_run = "short",
  },
  floating = {
    max_height = 0.9,
    max_width = 0.9,
  },
}
