local dap = require "dap"
local dapui = require "dapui"

dapui.setup {
  expand_lines = true,
  controls = {
    enabled = true,
    element = "repl",
  },
}

require("nvim-dap-virtual-text").setup {
  commented = true,
}

require("dap-ruby").setup()

vim.fn.sign_define("DapBreakpoint", { text = "", texthl = "DiagnosticError", linehl = "", numhl = "" })
vim.fn.sign_define("DapStopped", { text = "➡", texthl = "DiagnosticInfo", linehl = "", numhl = "" })

dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
  dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
  dapui.close()
end
