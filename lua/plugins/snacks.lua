return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    bigfile = { enabled = true },
    image = { enabled = true },
    quickfile = { enabled = true },
    notifier = { enabled = true },
    indent = {
      enabled = true,
      indent = { -- show subtle indentation levels
        enabled = false,
      },
      animate = {
        enabled = false,
      },
      scope = { -- highlights current scope
        enabled = true,
        hl = "SnacksIndent",
      },
    },
    scope = {
      enabled = true,
      cursor = false,
    },
    gitbrowse = { enabled = true },
    bufdelete = { enabled = true },
  },

  keys = {
    -- Buffer
    {
      "<leader>bd",
      function()
        Snacks.bufdelete()
      end,
      desc = "Buffer delete",
    },
    -- Git
    {
      "<leader>go",
      function()
        Snacks.gitbrowse()
      end,
      desc = "Open in browser (git)",
    },
  },
}
