require('nvim-treesitter').install({
  'bash',
  'c_sharp',
  'css',
  'graphql',
  'html',
  'javascript',
  'json',
  'kdl',
  'lua',
  'markdown',
  'markdown_inline',
  'nu',
  'python',
  'rust',
  'toml',
  'tsx',
  'typescript',
  'vue',
  'yaml',
})

vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldenable = false
