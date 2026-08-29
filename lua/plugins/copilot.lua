-- GitHub Copilot: inline suggestions plus a chat window.

local gh = require('util.pack').gh

vim.pack.add { gh 'github/copilot.vim' }

vim.pack.add { gh 'CopilotC-Nvim/CopilotChat.nvim' }
require('CopilotChat').setup {}

-- vim: ts=2 sts=2 sw=2 et
