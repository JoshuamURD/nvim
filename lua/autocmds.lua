require "nvchad.autocmds"
local autocmd = vim.api.nvim_create_autocmd

autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line "'\""
    if
      line > 1
      and line <= vim.fn.line "$"
      and vim.bo.filetype ~= "commit"
      and vim.fn.index({ "xxd", "gitrebase" }, vim.bo.filetype) == -1
    then
      vim.cmd 'normal! g`"'
    end
  end,
})

-- PHP and Symfony-specific file associations
autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.twig", "*.html.twig"},
  callback = function()
    vim.bo.filetype = "twig"
  end,
})

autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.php.dist", "*.phar"},
  callback = function()
    vim.bo.filetype = "php"
  end,
})

-- Symfony configuration files
autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*/config/*.yaml", "*/config/*.yml"},
  callback = function()
    vim.bo.filetype = "yaml"
  end,
})

-- Go templ file associations
autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.templ"},
  callback = function()
    vim.bo.filetype = "templ"
  end,
})
