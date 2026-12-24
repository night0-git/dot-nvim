return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        globalstatus = true,
        component_separators = "",
        section_separators = "",
      },
      extensions = { "lazy", "oil", "fzf" },
    },
  },

  {
    "Bekaboo/dropbar.nvim",
    lazy = false,
    opts = function(_, opts)
      local default_enable = require("dropbar.configs").opts.bar.enable

      opts.bar = opts.bar or {}
      opts.bar.enable = function(buf, win, info)
        if vim.bo[buf].buftype == "terminal" or vim.fn.bufname(buf):match("^term://") then
          return false
        end
        return default_enable(buf, win, info)
      end
    end,
    keys = {
      {
        "<leader>;",
        function()
          require("dropbar.api").pick()
        end,
        desc = "Pick symbols in winbar",
      },
      {
        "[;",
        function()
          require("dropbar.api").goto_context_start()
        end,
        desc = "Go to start of current context",
      },
      {
        "];",
        function()
          require("dropbar.api").select_next_context()
        end,
        desc = "Select next context",
      },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      win = { border = "rounded" },
    },
    keys = {
      {
        "<leader>?",
        function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)",
      },
    },
  },

  {
    "kevinhwang91/nvim-hlslens",
    opts = {},
  },
}
