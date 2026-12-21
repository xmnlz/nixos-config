local telescope = require('telescope')
local builtin = require('telescope.builtin')


telescope.setup {
  defaults = {
    file_ignore_patterns = { 'node_modules' },
    sorting_strategy = "ascending",
    path_display = { "filename_first" },
    layout_config = {
      vertical = { preview_cutoff = 0 },
    },
  },
  pickers = {
    lsp_references = {
      layout_strategy = "vertical",
      layout_config = {
        preview_height = 0.55,
      },
    },

    lsp_definitions = {
      layout_strategy = "vertical",
      layout_config = {
        preview_height = 0.55,
      },
    },

    lsp_implementations = {
      layout_strategy = "vertical",
      layout_config = {
        preview_height = 0.55,
      },
    },
  },
}

pcall(require('telescope').load_extension, 'fzf')

vim.keymap.set('n', '<leader>sf', builtin.find_files)
vim.keymap.set('n', '<leader>sw', builtin.grep_string)
vim.keymap.set('n', '<leader>sg', builtin.live_grep)
vim.keymap.set('n', '<leader>s.', builtin.oldfiles)
vim.keymap.set('n', '<leader><leader>', builtin.buffers)

vim.keymap.set('n', '<leader>/', function()
  builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end)
