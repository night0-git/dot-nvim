return {
  {
    "lewis6991/gitsigns.nvim",
    lazy = false,
    opts = {
      current_line_blame = true,
      preview_config = {
        border = "rounded",
      },
    },
    keys = {
      {
        "]c",
        function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            require("gitsigns").nav_hunk("next")
          end
        end,
        desc = "Next hunk",
      },
      {
        "[c",
        function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            require("gitsigns").nav_hunk("prev")
          end
        end,
        desc = "Previous hunk",
      },
      {
        "<leader>hp",
        function()
          require("gitsigns").preview_hunk()
        end,
        desc = "Preview hunk",
      },
      {
        "<leader>hs",
        function()
          require("gitsigns").stage_hunk()
        end,
        desc = "Stage hunk",
      },
      {
        "<leader>hr",
        function()
          require("gitsigns").reset_hunk()
        end,
        desc = "Reset hunk",
      },
      {
        "<leader>hs",
        function()
          require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end,
        mode = "v",
        desc = "Stage selected lines",
      },
      {
        "<leader>hr",
        function()
          require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end,
        mode = "v",
        desc = "Reset selected lines",
      },
      {
        "<leader>hb",
        function()
          require("gitsigns").blame_line({ full = true })
        end,
        desc = "Blame line",
      },
      {
        "ih",
        function()
          require("gitsigns").select_hunk()
        end,
        mode = { "o", "x" },
        desc = "Select hunk",
      },
    },
  },

  {
    "martindur/zdiff.nvim",
    cmd = "Zdiff",
    keys = {
      { "<leader>zd", "<cmd>tab split<cr><cmd>Zdiff<cr>", desc = "Zdiff (uncommitted)" },
      { "<leader>zD", "<cmd>tab split<cr><cmd>Zdiff main<cr>", desc = "Zdiff (vs main)" },
      { "e", "<cmd>ZdiffOpen<cr>", ft = "zdiff", desc = "Zdiff open" },
      { "<CR>", "<cmd>ZdiffToggle<cr>", ft = "zdiff", desc = "Zdiff toggle" },
      { "R", "<cmd>ZdiffRefresh<cr>", ft = "zdiff", desc = "Zdiff refresh" },
      {
        "q",
        function()
          local buf = vim.api.nvim_get_current_buf()
          if vim.fn.tabpagenr("$") > 1 and vim.fn.winnr("$") == 1 then
            vim.cmd("tabclose")
          end
          if vim.api.nvim_buf_is_valid(buf) then
            vim.api.nvim_buf_delete(buf, {})
          end
        end,
        ft = "zdiff",
        desc = "Zdiff close",
      },
    },
  },
}
