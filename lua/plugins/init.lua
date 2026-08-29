-- Plugin load order. Each module installs its own plugins with `vim.pack.add`
-- and configures them, along with any keymaps specific to them.

-- Must run before the first `vim.pack.add`, or build steps are skipped
-- on a fresh install.
require('util.pack').setup_build_hooks()

require 'plugins.ui'
require 'plugins.telescope' -- registers its LspAttach autocmd before plugins.lsp
require 'plugins.lsp'
require 'plugins.format'
require 'plugins.completion'
require 'plugins.treesitter'
require 'plugins.oil'
require 'plugins.leap'
require 'plugins.git'
require 'plugins.copilot'

-- vim: ts=2 sts=2 sw=2 et
