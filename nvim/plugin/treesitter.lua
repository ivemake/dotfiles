require('nvim-treesitter.config').setup({
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
})

vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'nvim_treesitter#foldexpr()'
vim.o.foldenable = false
