return {
  "rmagatti/auto-session",
  lazy = false,
  dependencies = {
    "nvim-telescope/telescope.nvim", -- This will add session picker to telescope
  },
  keys = {
    -- Session management keybindings
    { "<leader>wr", "<cmd>SessionRestore<CR>", desc = "Restore session for cwd" },
    { "<leader>ws", "<cmd>SessionSave<CR>", desc = "Save session for auto session root dir" },
    { "<leader>wa", "<cmd>SessionToggleAutoSave<CR>", desc = "Toggle autosave" },
    { "<leader>wd", "<cmd>SessionDelete<CR>", desc = "Delete session for cwd" },
    { "<leader>wf", "<cmd>SessionSearch<CR>", desc = "Search sessions" },
  },
  opts = {
    -- Enable logging for debugging
    log_level = "error",
    
    -- Auto save session
    auto_save_enabled = true,
    auto_restore_enabled = true,
    
    -- Auto session root directory
    auto_session_root_dir = vim.fn.stdpath "data" .. "/sessions/",
    
    -- Suppress session create/restore if in one of these directories
    auto_session_suppress_dirs = {
      "~/",
      "~/Projects",
      "~/Downloads",
      "/",
    },
    
    -- Auto save session on exit
    auto_session_enable_last_session = false,
    
    -- Use git branch in session name if in a git repo
    auto_session_use_git_branch = true,
    
    -- Session lens configuration for telescope integration
    session_lens = {
      -- If load_on_setup is set to false, one needs to eventually call `require("auto-session").setup_session_lens()` if they want to use session-lens.
      load_on_setup = true,
      theme_conf = { border = true },
      previewer = false,
    },
    
    -- Pre and post hooks
    pre_save_cmds = {
      "cclose",        -- Close quickfix
      "lclose",        -- Close location list
    },
    
    -- Commands to run after session restore
    post_restore_cmds = {
      -- You can add commands here to run after session restore
    },
  },
  config = function(_, opts)
    require("auto-session").setup(opts)
  end,
}