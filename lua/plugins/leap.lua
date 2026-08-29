-- leap.nvim -- jump anywhere on screen with a two-character search.
-- Upstream moved to Codeberg (https://codeberg.org/andyg/leap.nvim);
-- GitHub is now a read-only mirror.

local pack = require 'util.pack'

vim.pack.add {
  pack.gh 'tpope/vim-repeat',
  { src = pack.cb 'andyg/leap.nvim', name = 'leap.nvim' },
}

vim.keymap.set({ 'n', 'v' }, '<leader>ls', '<Plug>(leap)', { desc = 'Leap forward' })

-- vim: ts=2 sts=2 sw=2 et
