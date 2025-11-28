local lint = require("lint")
local ruby_utils = require "utils.ruby"

lint.linters_by_ft = {
  python = { "ruff" },
  javascript = { "eslint_d" },
  typescript = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  typescriptreact = { "eslint_d" },
  ruby = { "rubocop" },
  -- php = { "phpcs" }, -- Commented out until phpcs is properly configured
}

-- Configure ruff to include docstring rules and work with uv
if vim.fn.executable("uv") == 1 then
  lint.linters.ruff.cmd = "uv"
  lint.linters.ruff.args = {
    "run", "ruff", "check",
    "--select=D", -- Enable pydocstyle rules (docstring conventions)
    "--output-format=json",
    "--no-cache",
    "--stdin-filename",
    function() return vim.api.nvim_buf_get_name(0) end,
    "-",
  }
else
  lint.linters.ruff.cmd = "ruff"
  lint.linters.ruff.args = {
    "check",
    "--select=D", -- Enable pydocstyle rules (docstring conventions)
    "--output-format=json",
    "--no-cache",
    "--stdin-filename",
    function() return vim.api.nvim_buf_get_name(0) end,
    "-",
  }
end

local rubocop = lint.linters.rubocop
if rubocop then
  rubocop.cmd = function()
    local filename = vim.api.nvim_buf_get_name(0)
    return ruby_utils.command_for(filename, "rubocop")
  end
  rubocop.args = function()
    local filename = vim.api.nvim_buf_get_name(0)
    local _, base_args = ruby_utils.cmd_and_args(filename, "rubocop")
    local args = vim.deepcopy(base_args)
    vim.list_extend(args, {
      "--format",
      "json",
      "--force-exclusion",
      "--server",
      "--stdin",
      filename,
    })
    return args
  end
end

-- Auto-run linting
vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
  callback = function()
    lint.try_lint()
  end,
})
