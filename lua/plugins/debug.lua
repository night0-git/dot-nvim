return {
  "https://github.com/mfussenegger/nvim-dap",
  dependencies = {
    "igorlfs/nvim-dap-view",
    { "thehamsta/nvim-dap-virtual-text", opts = {} },
  },
  keys = {
    { "<leader>dt", "<cmd>DapViewToggle<cr>", desc = "Toggle debug view" },
    { "<leader>db", "<cmd>DapToggleBreakpoint<cr>", desc = "Toggle breakpoint" },
    { "<leader>dc", "<cmd>DapContinue<cr>", desc = "Resume execution" },
    { "<leader>dw", "<cmd>DapViewWatch<cr>", desc = "Add to watchlist" },
  },
}
