return {
  "dcampos/cmp-emmet-vim",
  dependencies = {
    "mattn/emmet-vim",
  },
  ft = { "html", "css", "javascript", "typescript", "jsx", "tsx", "vue", "svelte", "templ" },
  config = function()
    -- Configure Emmet for templ files
    vim.g.user_emmet_settings = {
      templ = {
        extends = "html",
        quote_char = '"',
      },
      html = {
        quote_char = '"',
      },
    }
    
    -- Disable manual Emmet trigger since we want CMP integration
    vim.g.user_emmet_install_global = 0
    vim.g.user_emmet_install_command = 0
  end,
}