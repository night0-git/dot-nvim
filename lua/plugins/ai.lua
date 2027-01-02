return {
  {
    "zbirenbaum/copilot.lua",
    dependencies = {
      {
        "copilotlsp-nvim/copilot-lsp",
        opts = {
          nes = {
            move_count_threshold = 10, -- vertical cursor moves before the diff disappears
            count_horizontal_moves = false,
          },
        },
      },
    },
    event = "InsertEnter",
    init = function()
      vim.g.copilot_nes_debounce = 150
    end,
    opts = {
      suggestion = {
        enabled = false,
      },
      nes = {
        enabled = true,
        auto_trigger = true,
        keymap = {
          accept_and_goto = "<M-a>",
          accept = "<M-e>",
          dismiss = "<Esc>",
        },
      },
    },
    config = function(_, opts)
      require("copilot").setup(opts)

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
    config = function(_, opts)
      require("remark").setup(opts)
      -- Preserve recording order instead of sorting by file and line.
      require("remark.exporters.text").sorted = function(comments)
        return vim.list_slice(comments)
      end
    end,
    keys = {
      { "<leader>rc", "<cmd>RemarkComment<cr>", mode = { "n", "x" }, desc = "Remark Comment" },
      { "<leader>rf", "<cmd>RemarkComment!<cr>", desc = "Remark Comment (file)" },
      {
        "<leader>rr",
        "<cmd>RemarkEdit<cr>",
        mode = { "n", "x" },
        desc = "Remark Edit under cursor",
      },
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
