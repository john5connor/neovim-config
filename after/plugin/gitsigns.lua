local gitsigns = require('gitsigns')

gitsigns.setup({
  -- Review worktrees hold staged-but-uncommitted work, which the default base (index) would hide.
  base = 'HEAD',
  on_attach = function(bufnr)
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
    end
    map(']c', function() gitsigns.nav_hunk('next') end, 'Next change')
    map('[c', function() gitsigns.nav_hunk('prev') end, 'Previous change')
    map('<leader>gp', gitsigns.preview_hunk_inline, 'Preview change inline')
    map('<leader>gd', gitsigns.diffthis, 'Diff file against HEAD')
    map('<leader>gb', gitsigns.blame_line, 'Blame line')
  end,
})
