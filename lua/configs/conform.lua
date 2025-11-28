local ruby_utils = require "utils.ruby"

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format", "ruff_fix" },
    go = { "goimports", "gofmt" },
    css = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    astro = { "prettier" },
    tsx = { "prettier" },
    jsx = { "prettier" },
    json = { "prettier" },
    markdown = { "prettier" },
    rust = { "rustfmt" },
    php = { "php_cs_fixer" },
    ruby = { "standardrb", "rubocop" },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 500,
    lsp_fallback = true,
  },

  formatters = {
    rubocop = {
      command = function(_, ctx)
        local command = ruby_utils.command_for(ctx.filename, "rubocop")
        return command
      end,
      args = function(_, ctx)
        local _, base_args = ruby_utils.cmd_and_args(ctx.filename, "rubocop")
        local args = vim.deepcopy(base_args)
        vim.list_extend(args, {
          "--stderr",
          "--stdin",
          "$FILENAME",
          "--format",
          "quiet",
          "--fail-level",
          "fatal",
          "--fix-layout",
        })
        return args
      end,
      stdin = true,
      cwd = function(_, ctx)
        return ruby_utils.project_root(ctx.filename) or ctx.dirname
      end,
      condition = function(ctx)
        return ruby_utils.has_binstub(ctx.filename, "rubocop")
          or ruby_utils.has_bundle(ctx.filename)
          or vim.fn.executable("rubocop") == 1
      end,
    },
    standardrb = {
      command = function(_, ctx)
        return ruby_utils.command_for(ctx.filename, "standardrb")
      end,
      args = function(_, ctx)
        local _, base_args = ruby_utils.cmd_and_args(ctx.filename, "standardrb")
        local args = vim.deepcopy(base_args)
        vim.list_extend(args, { "--stdin", "$FILENAME" })
        return args
      end,
      stdin = true,
      cwd = function(_, ctx)
        return ruby_utils.project_root(ctx.filename) or ctx.dirname
      end,
      condition = function(ctx)
        return ruby_utils.has_binstub(ctx.filename, "standardrb")
          or ruby_utils.has_bundle(ctx.filename)
          or vim.fn.executable("standardrb") == 1
      end,
    },
  },
}

return options
