-- oil.nvim -- file explorer that edits directories as normal buffers.

local gh = require('util.pack').gh

vim.pack.add { gh 'stevearc/oil.nvim' }
---@module 'oil'
---@type oil.SetupOpts
require('oil').setup {
  view_options = {
    show_hidden = true,
  },
}

vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })

-- vim: ts=2 sts=2 sw=2 et
