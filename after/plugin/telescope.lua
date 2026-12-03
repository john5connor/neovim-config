local telescope = require('telescope')
local builtin = require('telescope.builtin')

telescope.setup({
  defaults = {
    file_ignore_patterns = { "^target/", "/target/", "node_modules/", "%.git/" },
    path_display = { "filename_first" },
    layout_config = { horizontal = { preview_width = 0.45 } },
  },
})
pcall(telescope.load_extension, 'fzf')

vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Find in path' })
vim.keymap.set('n', '<leader>fp', builtin.live_grep, { desc = 'Find in path' })
vim.keymap.set('n', '<leader>fw', builtin.grep_string, { desc = 'Find word under cursor' })
vim.keymap.set('n', '<leader>fr', builtin.oldfiles, { desc = 'Recent files' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Open buffers' })
vim.keymap.set('n', '<leader>gc', builtin.git_status, { desc = 'Changed files' })

vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Find git files' })
vim.keymap.set('n', '<leader>ps', function()
    builtin.grep_string({ search = vim.fn.input("Grep > ") })
end)
