return {
  {
    "zbirenbaum/copilot.lua",
    dependencies = { "copilotlsp-nvim/copilot-lsp" },
    event = "InsertEnter",
    opts = {
      suggestion = {
        auto_trigger = true,
      },
      nes = {
        enable = true,
        auto_trigger = true,
      },
    },
    config = function()
      local m = require("config.keymaps")
      m.map("i", "<Esc>", function()
        if not require("copilot-lsp.nes").clear() then
          m.feed_keys("<Esc>")
        end
      end, "Clear Copilot suggestion")
    end,
  },

  {
    "smnatale/remark.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
    keys = {
      { "<leader>rc", "<cmd>RemarkComment<cr>", mode = { "n", "x" }, desc = "Remark Comment" },
      { "<leader>rf", "<cmd>RemarkComment!<cr>", desc = "Remark Comment (file)" },
      {
        "<leader>rd",
        function()
          require("remark").done()
          local session = require("remark.session")
          local locations = require("remark.locations")
          -- Simulate the local discard_all() function in remark's internal.
          for _, c in ipairs(session.all()) do
            locations.detach(c)
          end
          session.clear()
        end,
        desc = "Remark Done (copy to clipboard)",
      },
    },
  },
}
