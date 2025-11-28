return {
  "windwp/nvim-ts-autotag",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("nvim-ts-autotag").setup({
      opts = {
        -- Defaults
        enable_close = true, -- Auto close tags
        enable_rename = true, -- Auto rename pairs of tags
        enable_close_on_slash = false -- Auto close on trailing </
      },
      -- Also override individual filetype configs, these take priority.
      -- Empty by default, useful if one of the "opts" global settings
      -- doesn't work well in a specific filetype
      per_filetype = {
        ["html"] = {
          enable_close = true
        },
        ["templ"] = {
          enable_close = true,
          enable_rename = true,
        },
        ["javascript"] = {
          enable_close = true,
          enable_rename = true,
        },
        ["typescript"] = {
          enable_close = true,
          enable_rename = true,
        },
        ["javascriptreact"] = {
          enable_close = true,
          enable_rename = true,
        },
        ["typescriptreact"] = {
          enable_close = true,
          enable_rename = true,
        }
      }
    })
  end,
}