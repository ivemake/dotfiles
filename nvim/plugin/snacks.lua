local snacks = require('snacks')

snacks.setup({
  bigfile = { enabled = true },
  quickfile = { enabled = true },
  statuscolumn = {
    enabled = true,
  },
  input = { enabled = true },
  notifier = { enabled = true },
  picker = {
    enabled = true,
    layout = {
      preset = 'ivy_split',
    },
  },
})

local keymap = vim.keymap.set
keymap('n', '<leader><leader>', function()
  snacks.picker.resume()
end, { desc = 'Resume last picker' })
keymap('n', '<leader>ff', function()
  snacks.picker.files()
end, { desc = 'Find Files' })
keymap('n', '<leader>fg', function()
  snacks.picker.grep()
end, { desc = 'Grep' })
keymap('n', '<leader>fr', function()
  snacks.picker.recent()
end, { desc = 'Show recent files' })

keymap('n', '<leader>gs', function()
  snacks.picker.git_status()
end, { desc = 'Git Status' })
keymap('n', '<leader>gd', function()
  snacks.picker.git_diff()
end, { desc = 'Git Diff (Hunks)' })

keymap('n', '<leader>ls', function()
  snacks.picker.lsp_symbols()
end, { desc = 'LSP Symbols' })
keymap('n', '<leader>lS', function()
  snacks.picker.lsp_workspace_symbols()
end, { desc = 'LSP Workspace Symbols' })
