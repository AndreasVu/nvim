-- Git and quickfix tooling. Gutter signs live in `plugins/ui.lua` (gitsigns).

local gh = require('util.pack').gh

-- [[ lazygit.nvim ]]
vim.pack.add { gh 'kdheepak/lazygit.nvim' }
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<cr>', { desc = 'LazyGit' })

-- [[ nvim-bqf ]] -- better quickfix window
vim.pack.add { gh 'kevinhwang91/nvim-bqf' }

-- vim: ts=2 sts=2 sw=2 et
