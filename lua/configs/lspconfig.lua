-- Load base46 LSP theme
local ruby_utils = require "utils.ruby"

dofile(vim.g.base46_cache .. "lsp")

-- Set up LSP attach autocmd (replaces NvChad defaults)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("NvChadLspAttach", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    local bufnr = args.buf

    -- Set up key mappings
    local opts = { buffer = bufnr, silent = true }
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
    vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set("n", "<space>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<space>f", function()
      vim.lsp.buf.format { async = true }
    end, opts)
  end,
})

-- Configure diagnostics before LSP setup
vim.diagnostic.config {
  virtual_text = {
    prefix = "●",
    spacing = 4,
    format = function(diagnostic)
      local max_width = vim.o.columns - 40
      if #diagnostic.message > max_width then
        return diagnostic.message:sub(1, max_width - 3) .. "..."
      end
      return diagnostic.message
    end,
  },
  signs = true,
  update_in_insert = true,
  float = {
    focusable = false,
    style = "minimal",
    border = "rounded",
    header = "",
    prefix = "",
    max_width = 80,
    wrap = true,
  },
}

local function ruby_root_dir(fname)
  local path = fname
  if not path or path == "" then
    path = vim.api.nvim_buf_get_name(0)
  end
  if path == "" then
    path = vim.loop.cwd()
  end
  return ruby_utils.project_root(path) or vim.fs.dirname(path) or vim.loop.cwd()
end

vim.lsp.config.ruby_lsp = {
  cmd = { "sh", "-c", ruby_utils.shell_wrapper("ruby-lsp") },
  filetypes = { "ruby", "eruby", "rbs" },
  root_dir = ruby_root_dir,
  settings = {
    ruby_lsp = {
      enableExperimentalFeatures = true,
      formatWithSorbet = false,
      semanticHighlighting = true,
      inlayHints = {
        enabled = true,
      },
      diagnostics = {
        enabled = true,
      },
    },
  },
}

-- Configure Lua Language Server (replaces NvChad default)
vim.lsp.config.lua_ls = {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        library = {
          vim.fn.expand "$VIMRUNTIME/lua",
          vim.fn.expand "$VIMRUNTIME/lib/lua",
          vim.fn.stdpath "data" .. "/lazy/ui/nvchad_types",
          vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
          "${3rd}/luv/library",
        },
        maxPreload = 100000,
        preloadFileSize = 10000,
      },
      diagnostics = {
        globals = { "vim" },
      },
    },
  },
}

-- Use modern vim.lsp.config API for simple servers
local servers = { "cssls", "astro" }

for _, server in ipairs(servers) do
  vim.lsp.config[server] = {}
end


-- Configure templ server with Go support and HTML completion
vim.lsp.config.templ = {
  on_attach = function(client, bufnr)
    -- Enable auto-imports and code actions for templ files
    client.server_capabilities.codeActionProvider = true
    
    -- Set up key mappings for templ files
    local opts = { buffer = bufnr, silent = true }
    vim.keymap.set("n", "<leader>lo", "<cmd>lua vim.lsp.buf.code_action({context = {only = {'source.organizeImports'}}})<CR>", opts)
    vim.keymap.set("n", "<leader>li", "<cmd>lua vim.lsp.buf.code_action({context = {only = {'source.addMissingImports'}}})<CR>", opts)
  end,
  filetypes = { "templ" },
  settings = {
    templ = {
      -- Enable experimental features for better Go integration
      experimentalFeatures = {
        rawGo = true,
      },
    },
  },
}

-- Configure Shopify Liquid LSP
vim.lsp.config.shopify_liquid = {
  cmd = { "shopify", "theme", "language-server" },
  filetypes = { "liquid" },
  root_dir = function(fname)
    return vim.fs.dirname(vim.fs.find({"shopify.theme.toml", "config.yml", ".shopify", ".git"}, { path = fname, upward = true })[1])
      or vim.fn.getcwd()
  end,
  settings = {},
}

-- Configure gopls with import management
vim.lsp.config.gopls = {
  settings = {
    gopls = {
      gofumpt = true,
      codelenses = {
        gc_details = false,
        generate = true,
        regenerate_cgo = true,
        run_govulncheck = true,
        test = true,
        tidy = true,
        upgrade_dependency = true,
        vendor = true,
      },
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
      analyses = {
        nilness = true,
        unusedparams = true,
        unusedwrite = true,
        useany = true,
      },
      usePlaceholders = true,
      completeUnimported = true,
      staticcheck = true,
      directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-server", "-node_modules" },
      semanticTokens = true,
    },
  },
}

-- Configure Svelte LSP with explicit command
vim.lsp.config.svelte = {
  cmd = { "svelteserver", "--stdio" },
  filetypes = { "svelte" },
}

-- Configure pyright for uv projects
vim.lsp.config.pyright = {
  before_init = function(_, config)
    -- Try to find uv's Python interpreter
    local uv_python = vim.fn.system("uv run which python"):gsub("%s+", "")
    if vim.v.shell_error == 0 and vim.fn.executable(uv_python) == 1 then
      config.settings.python.pythonPath = uv_python
    end
  end,
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      },
    },
  },
}

-- Configure html server with enhanced templ support
vim.lsp.config.html = {
  filetypes = { "html", "templ" },
  settings = {
    html = {
      format = {
        templating = true,
        wrapLineLength = 120,
        wrapAttributes = "auto",
      },
      hover = {
        documentation = true,
        references = true,
      },
      completion = {
        attributeDefaultValue = "doublequotes",
      },
    },
  },
}

-- Configure htmx server
vim.lsp.config.htmx = {
  filetypes = { "html", "templ" },
}

-- Configure tailwind server
vim.lsp.config.tailwindcss = {
  filetypes = { "html", "templ", "astro", "javascript", "typescript", "svelte", "vue" },
  settings = {
    tailwindCSS = {
      includeLanguages = {
        templ = "html",
      },
    },
  },
}

-- Configure PHP LSP with Intelephense
vim.lsp.config.intelephense = {
  settings = {
    intelephense = {
      files = {
        maxSize = 5000000,
        associations = { "*.php", "*.phtml", "*.twig" },
        exclude = {
          "**/storage/**",
          "**/node_modules/**",
          "**/public/storage/**",
          "**/bootstrap/cache/**",
          "**/var/**",
          "**/cache/**",
        },
      },
      stubs = {
        "apache",
        "bcmath",
        "bz2",
        "calendar",
        "com_dotnet",
        "Core",
        "ctype",
        "curl",
        "date",
        "dba",
        "dom",
        "enchant",
        "exif",
        "fileinfo",
        "filter",
        "fpm",
        "ftp",
        "gd",
        "hash",
        "iconv",
        "imap",
        "intl",
        "json",
        "ldap",
        "libxml",
        "mbstring",
        "mcrypt",
        "mysql",
        "mysqli",
        "oci8",
        "odbc",
        "openssl",
        "pcntl",
        "pcre",
        "PDO",
        "pdo_ibm",
        "pdo_mysql",
        "pdo_pgsql",
        "pdo_sqlite",
        "pgsql",
        "Phar",
        "posix",
        "pspell",
        "readline",
        "recode",
        "Reflection",
        "regex",
        "session",
        "shmop",
        "SimpleXML",
        "snmp",
        "soap",
        "sockets",
        "sodium",
        "SPL",
        "sqlite3",
        "standard",
        "superglobals",
        "sysvsem",
        "sysvshm",
        "tidy",
        "tokenizer",
        "xml",
        "xmlreader",
        "xmlrpc",
        "xmlwriter",
        "xsl",
        "Zend OPcache",
        "zip",
        "zlib",
        -- Symfony specific stubs
        "symfony",
      },
      environment = {
        includePaths = { "vendor/" },
      },
      format = {
        enable = false, -- We'll use php-cs-fixer for formatting
      },
      completion = {
        insertUseDeclaration = true,
        fullyQualifyGlobalConstantsAndFunctions = false,
        suggestObjectOperatorStaticMethods = true,
        maxItems = 100,
      },
      diagnostics = {
        enable = true,
        run = "onType",
        embeddedLanguages = false,
      },
    },
  },
  filetypes = { "php" },
  root_dir = function(fname)
    return vim.fs.dirname(vim.fs.find({"composer.json", ".git"}, { path = fname, upward = true })[1])
      or vim.fn.getcwd()
  end,
}
