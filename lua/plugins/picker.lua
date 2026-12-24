return {
  {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    lazy = false, -- used as picker for many other plugins
    ---@module "fzf-lua"
    ---@type fzf-lua.Config|{}
    ---@diagnostic disable: missing-fields
    opts = {
      "telescope",
      winopts = {
        -- Because the picker window is a terminal, <C-j> and <C-k> need to
        -- be passed directly to fzf.
        on_create = function()
          vim.keymap.set("t", "<C-j>", "<C-j>", { buffer = true, nowait = true })
          vim.keymap.set("t", "<C-k>", "<C-k>", { buffer = true, nowait = true })
        end,
      },
      files = {
        no_ignore = true,
      },
      colorschemes = {
        actions = {
          ["default"] = function(selected)
            local scheme = selected[1]
            vim.cmd("SetColorscheme " .. scheme)
          end,
        },
      },
      actions = {
        files = {
          true,
          ["ctrl-y"] = {
            fn = function(selected)
              local entries = {}
              for _, item in ipairs(selected) do
                local entry = item:match("[!-~].*")
                if entry then
                  table.insert(entries, entry)
                end
              end
              if #entries > 0 then
                vim.fn.setreg("+", table.concat(entries, "\n"))
              end
            end,
            exec_silent = true,
          },
        },
      },
    },
    ---@diagnostic enable: missing-fields

    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<leader>fr", "<cmd>FzfLua live_grep<cr>", desc = "Live grep" },
      { "<leader>fg", "<cmd>FzfLua git_files<cr>", desc = "Find git files" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Find buffers" },
      { "<leader>fc", "<cmd>FzfLua colorschemes<cr>", desc = "Find colorschemes" },
      { "<leader>fo", "<cmd>Obsidian quick_switch<cr>", desc = "Find Obsidian notes" },
    },
  },
}
