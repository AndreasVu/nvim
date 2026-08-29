-- Formatting via conform.nvim, on save and on demand.

local gh = require('util.pack').gh

vim.pack.add { gh 'stevearc/conform.nvim' }
require('conform').setup {
  notify_on_error = true,
  format_on_save = function(bufnr)
    -- Skip languages without a well standardized coding style.
    local disable_filetypes = { c = true, cpp = true }
    if disable_filetypes[vim.bo[bufnr].filetype] then
      return nil
    else
      return { timeout_ms = 500 }
    end
  end,
  default_format_opts = {
    lsp_format = 'fallback',
  },
  formatters_by_ft = {
    lua = { lsp_format = 'prefer' },
    -- Conform can also run multiple formatters sequentially
    -- You can use 'stop_after_first' to run the first available formatter from the list
    javascript = { 'eslint', 'prettierd', 'prettier', stop_after_first = true },
    typescript = { 'eslint', 'prettierd', 'prettier', stop_after_first = true },
    typescriptreact = { 'eslint', 'prettierd', 'prettier', stop_after_first = true },
    javascriptreact = { 'eslint', 'prettierd', 'prettier', stop_after_first = true },
  },
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })

-- vim: ts=2 sts=2 sw=2 et
