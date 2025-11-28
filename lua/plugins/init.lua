return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },
  {
    "hrsh7th/nvim-cmp",
    opts = function(_, opts)
      local cmp = require "cmp"
      
      -- The `sources` option controls what appears in the completion menu.
      -- We will filter the existing sources to remove the 'buffer' source.
      local sources = opts.sources
      local filtered_sources = {}

      for _, source in ipairs(sources) do
        -- Check the name of the source and exclude 'buffer'
        if source.name ~= "buffer" then
          table.insert(filtered_sources, source)
        end
      end

      -- Replace the original sources with our filtered list
      opts.sources = filtered_sources
      
      -- Set up filetype-specific sources after the main setup
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "html", "css", "javascript", "typescript", "jsx", "tsx", "vue", "svelte", "templ" },
        callback = function()
          local current_sources = opts.sources or {}
          local has_emmet = false
          
          -- Check if emmet_vim is already in sources
          for _, source in ipairs(current_sources) do
            if source.name == "emmet_vim" then
              has_emmet = true
              break
            end
          end
          
          -- Add emmet_vim if not present
          if not has_emmet then
            table.insert(current_sources, 1, { -- Insert at beginning for high priority
              name = "emmet_vim",
              max_item_count = 20,
            })
            
            -- Update the buffer-local CMP sources
            cmp.setup.buffer({
              sources = current_sources
            })
          end
        end,
      })

      -- Configure smart Tab handling that prioritizes neocodeium
      opts.mapping = opts.mapping or {}
      opts.mapping["<Tab>"] = cmp.mapping(function(fallback)
        -- Check if neocodeium has a suggestion first (AI completion takes priority)
        local neocodeium = require "neocodeium"
        if neocodeium.visible() then
          return neocodeium.accept()
        elseif cmp.visible() then
          cmp.select_next_item()
        else
          fallback()
        end
      end, { "i", "s" })

      opts.mapping["<S-Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.select_prev_item()
        else
          -- When CMP isn't visible, allow cycling through neocodeium suggestions
          local neocodeium = require "neocodeium"
          if neocodeium.visible() then
            neocodeium.cycle(-1)
          else
            fallback()
          end
        end
      end, { "i", "s" })

      return opts
    end,
  },

  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile", "BufWritePre" },
    config = function()
      require "configs.lint"
    end,
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- Configure Treesitter with text objects
  {
    "nvim-treesitter/nvim-treesitter",
    opts = require "configs.treesitter",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
  },

  -- Disable nvim-tree
  {
    "nvim-tree/nvim-tree.lua",
    enabled = false,
  },
}
