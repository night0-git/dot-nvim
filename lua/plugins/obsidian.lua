local sysname = vim.uv.os_uname().sysname
local obsidian_path
if sysname == "Linux" then
  obsidian_path = "/home/night0/Documents/Obsidian"
elseif sysname == "Windows" then
  obsidian_path = "/home/night0/Documents/Obsidian"
else
  obsidian_path = "/home/night0/Documents/Obsidian"
end

return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  cmd = { "Obsidian" },
  -- Only load this plugin when in the Obsidian vault, otherwise we load it by
  -- one of the keymaps below.
  event = {
    "BufReadPre " .. obsidian_path .. "/**.md",
    "BufNewFile " .. obsidian_path .. "/**.md",
  },
  ---@module 'obsidian'
  ---@type obsidian.config
  opts = {
    legacy_commands = false,
    picker = {
      name = "fzf-lua",
    },
    workspaces = {
      {
        name = "personal",
        path = obsidian_path,
      },
    },
    daily_notes = {
      folder = "Daily",
    },
    note_id_func = function(title)
      if title ~= nil then
        return (title:gsub('[\\/:*?"<>|]', ""))
      else
        return tostring(os.time())
      end
    end,
    ui = { enable = false }, -- avoid conflict with render-markdown
  },
  path = obsidian_path,
}
