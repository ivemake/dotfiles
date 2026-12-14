local conform = require('conform')
local js_formatter = { 'prettierd', 'prettier', lsp_format = 'fallback', stop_after_first = true }

conform.setup({
  formatters = {
    csharpier = {
      command = 'csharpier',
      args = { 'format', '--write-stdout' },
    },
  },
  formatters_by_ft = {
    lua = { 'stylua' },
    rust = { 'rustfmt', lsp_format = 'fallback' },
    javascript = js_formatter,
    javascriptreact = js_formatter,
    typescript = js_formatter,
    typescriptreact = js_formatter,
    vue = js_formatter,
    cs = { 'csharpier' },
  },
  format_on_save = {
    timeout_ms = 2500,
  },
})

vim.keymap.set('n', '<Leader>lf', function()
  conform.format({ async = true })
end, { desc = 'Format document' })

local lint = require('lint')
lint.linters_by_ft = {
  markdown = { 'vale' },
  typescript = { 'eslint_d' },
  typescriptreact = { 'eslint_d' },
  javascript = { 'eslint_d' },
  javascriptreact = { 'eslint_d' },
  vue = { 'eslint_d' },
}

vim.api.nvim_create_autocmd('BufWritePost', {
  group = vim.api.nvim_create_augroup('UserLint', { clear = true }),
  desc = 'Lint the saved buffer',
  callback = function(ev)
    vim.api.nvim_buf_call(ev.buf, function()
      lint.try_lint()
    end)
  end,
})
