--[[
Neovim configuration, started from https://github.com/nvim-lua/kickstart.nvim
and rebuilt 2026-08-04 on the vim.pack-based upstream, after the previous
lazy.nvim-based config broke against Neovim 0.12's core treesitter changes.

Personal additions on top of stock kickstart:
  - oil.nvim       (file explorer, "-" to open parent dir)
  - leap.nvim      (motion plugin, <leader>ls to leap)
  - lazygit.nvim   (<leader>gg)
  - nvim-bqf       (better quickfix window)
  - github/copilot.vim + CopilotChat.nvim
  - solarized.nvim as the active colorscheme

Layout:
  lua/config/*   core editor settings, keymaps, autocmds
  lua/plugins/*  one module per plugin or plugin group, each with its keymaps
  lua/util/*     shared helpers
--]]

-- Enable faster startup by caching compiled Lua modules. First, so it also
-- caches the modules required below.
vim.loader.enable()

require 'config.options' -- sets mapleader; must precede any plugin load
require 'config.keymaps'
require 'config.diagnostics'
require 'config.autocmds'
require 'plugins'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
