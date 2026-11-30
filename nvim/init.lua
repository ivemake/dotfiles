vim.loader.enable()
require('core')

vim.lsp.enable({
  'rust_analyzer',
  'lua_ls',
  'vtsls',
  'vue_ls',
  'graphql',
  'pyright',
})
