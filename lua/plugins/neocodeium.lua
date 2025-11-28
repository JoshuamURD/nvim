return {
  {
    "monkoose/neocodeium",
    event = "VeryLazy",
    config = function()
      local neocodeium = require "neocodeium"
      neocodeium.setup()
      
      -- Remove the Tab mapping here since it's now handled by nvim-cmp
      -- Add alternative keybindings for neocodeium-specific actions
      vim.keymap.set("i", "<A-]>", function()
        neocodeium.cycle(1)
      end, { silent = true, desc = "Neocodeium: Next suggestion" })
      
      vim.keymap.set("i", "<A-[>", function()
        neocodeium.cycle(-1)
      end, { silent = true, desc = "Neocodeium: Previous suggestion" })
      
      vim.keymap.set("i", "<A-c>", function()
        neocodeium.clear()
      end, { silent = true, desc = "Neocodeium: Clear suggestions" })
      
      -- Alternative accept mapping for when cmp is not handling it
      vim.keymap.set("i", "<A-f>", function()
        return neocodeium.accept()
      end, { expr = true, silent = true, desc = "Neocodeium: Accept suggestion" })
    end,
  },
}
