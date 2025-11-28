return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = {
      position = "bottom",
      width = 50,
      height = 10,
      auto_close = false,
      auto_open = false,
      auto_preview = true,
      auto_refresh = true,
      focus = false,
      follow = true,
      indent_lines = true,
      max_items = 200,
      multiline = true,
      pinned = false,
      warn_no_results = true,
      open_no_results = false,
      win = {
        position = "bottom",
        size = { width = 1.0, height = 0.25 },
        wo = {
          wrap = false,
        },
      },
      preview = {
        type = "split",
        relative = "win",
        position = "bottom",
        size = 0.3,
      },
    },
    keys = {
      {
        "<leader>dx",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Diagnostics (Trouble)",
      },
      {
        "<leader>dX",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Buffer Diagnostics (Trouble)",
      },
      {
        "<leader>cS",
        "<cmd>Trouble symbols toggle focus=false<cr>",
        desc = "Symbols (Trouble)",
      },
      {
        "<leader>dl",
        "<cmd>Trouble lsp toggle focus=false<cr>",
        desc = "LSP Definitions / references / ... (Trouble)",
      },
      {
        "<leader>dL",
        "<cmd>Trouble loclist toggle<cr>",
        desc = "Location List (Trouble)",
      },
      {
        "<leader>dQ",
        "<cmd>Trouble qflist toggle<cr>",
        desc = "Quickfix List (Trouble)",
      },
      {
        "<leader>dt",
        "<cmd>Trouble todo toggle<cr>",
        desc = "Todo/Fixme (Trouble)",
      },
      {
        "<leader>dr",
        "<cmd>Trouble lsp_references toggle<cr>",
        desc = "LSP References (Trouble)",
      },
      {
        "<leader>dd",
        "<cmd>Trouble lsp_definitions toggle<cr>",
        desc = "LSP Definitions (Trouble)",
      },
    },
  },
}
