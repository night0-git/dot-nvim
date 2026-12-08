-- Separate config file for the vscode-neovim extension.

vim.opt.clipboard = "unnamedplus"
vim.opt.swapfile = false

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.textwidth = 80
vim.opt.formatoptions:remove("t")

-- Tab size
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

vim.opt.number = true
vim.opt.cursorline = true

local function map(mode, key, func, desc, extra_opts)
  local opts = vim.tbl_extend("force", extra_opts or {}, { desc = desc or "" })

  vim.keymap.set(mode, key, func, opts)
end

-- Swap "p" for "P" to easily paste without overwriting register.
map({ "x" }, "p", "P")
map({ "x" }, "P", "p")

-- Keep selecting after indenting.
map("x", "<", "<gv")
map("x", ">", ">gv")
