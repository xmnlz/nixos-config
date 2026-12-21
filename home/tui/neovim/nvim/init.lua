require('vim._core.ui2').enable({})

require 'config.options'
require 'config.remap'
require 'config.lsp'

require 'plugins.blink'
require 'plugins.conform'
require 'plugins.theme'
require 'plugins.telescope'
require 'plugins.gitsigns'
require 'plugins.diffview'

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('x-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
