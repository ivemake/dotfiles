require('mini.icons').setup()

local mini_files = require('mini.files')
mini_files.setup()
vim.keymap.set('n', '<leader>e', function()
  local files = require('mini.files')

  if not files.close() then
    files.open(vim.api.nvim_buf_get_name(0))
  end
end, { desc = 'Toggle file explorer' })

vim.cmd.colorscheme('luna')

require('mini.statusline').setup()
require('mini.tabline').setup({
  show_icons = false,
})
