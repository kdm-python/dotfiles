-- ========================================
-- General
-- ========================================

-- Clipboard
vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = function() return {} end,
    ['*'] = function() return {} end,
  },
}

vim.opt.clipboard = 'unnamedplus'

-- Show line numbers
vim.opt.number = true

-- Use the built-in habamax colorscheme
vim.cmd.colorscheme("habamax")

-- Turn off word wrap
vim.opt.wrap = false

-- Mac OS clipboard
vim.opt.clipboard = "unnamedplus"

-- Relative line numbers
vim.wo.relativenumber = true

-- Mouse support
-- vim.opt.mouse = ""

-- Esc clears highlight
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>")

-- ========================================
-- Default indentation (Python)
-- ========================================

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- ========================================
-- JavaScript / TypeScript
-- ========================================

local js_group = vim.api.nvim_create_augroup("JavaScriptIndent", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    group = js_group,
    pattern = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.autoindent = true
        vim.opt_local.smartindent = true
    end,
})
