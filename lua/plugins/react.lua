return {
  -- TypeScript utilities (modern alternative)
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    config = function()
      require("typescript-tools").setup({
        on_attach = function(client, bufnr)
          -- Disable formatting in favor of prettier
          client.server_capabilities.documentFormattingProvider = false
          client.server_capabilities.documentRangeFormattingProvider = false
        end,
        settings = {
          -- Use ts_ls (modern) instead of tsserver
          tsserver_path = nil,
          tsserver_plugins = {},
          tsserver_max_memory = "auto",
          tsserver_format_options = {},
          tsserver_file_preferences = {},
          tsserver_locale = "en",
          -- Enable inlay hints
          include_completions_with_insert_text = true,
          code_lens = "off",
          disable_member_code_lens = true,
        },
      })
    end,
  },

  -- Better React development with hooks and snippets
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      local autopairs = require("nvim-autopairs")
      autopairs.setup({
        check_ts = true, -- Use treesitter for better pair detection
        ts_config = {
          lua = { "string", "source" },
          javascript = { "string", "template_string" },
          typescript = { "string", "template_string" },
          javascriptreact = { "string", "template_string" },
          typescriptreact = { "string", "template_string" },
        },
        disable_filetype = { "TelescopePrompt", "spectre_panel" },
        fast_wrap = {
          map = '<M-e>',
          chars = { '{', '[', '(', '"', "'" },
          pattern = string.gsub([[ [%'%"%)%>%]%)%}%,] ]], '%s+', ''),
          offset = 0, -- Offset from pattern match
          end_key = '$',
          keys = 'qwertyuiopzxcvbnmasdfghjkl',
          check_comma = true,
          highlight = 'PmenuSel',
          highlight_grey = 'LineNr'
        },
      })

      -- Add React-specific pairs
      local Rule = require('nvim-autopairs.rule')
      local cond = require('nvim-autopairs.conds')
      
      -- Add < > pairs for JSX
      autopairs.add_rules({
        Rule("<", ">")
          :with_pair(cond.before_regex("%a+"))
          :with_move(function(opts) return opts.char == ">" end),
      })

      -- Integration with nvim-cmp
      local cmp_autopairs = require('nvim-autopairs.completion.cmp')
      local cmp = require('cmp')
      cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
    end,
  },

  -- Enhanced JSX/TSX commenting
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    config = function()
      require('ts_context_commentstring').setup({
        enable_autocmd = false,
        languages = {
          typescript = "// %s",
          typescriptreact = {
            style_element = "{/* %s */}",
            __default = "// %s",
            __multiline = "/* %s */",
          },
          javascript = "// %s",
          javascriptreact = {
            style_element = "{/* %s */}",
            __default = "// %s",
            __multiline = "/* %s */",
          },
        },
      })
      
      -- Integration with Comment.nvim if available
      local ok, comment = pcall(require, "Comment")
      if ok then
        comment.setup({
          pre_hook = require('ts_context_commentstring.integrations.comment_nvim').create_pre_hook(),
        })
      end
    end,
  },
}