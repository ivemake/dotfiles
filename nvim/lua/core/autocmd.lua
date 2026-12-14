local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

autocmd('TextYankPost', {
  callback = function()
    vim.hl.hl_op({ higroup = 'Visual', timeout = 200 })
  end,
})

local lsp_group = augroup('UserLsp', {
  clear = true,
})
autocmd('LspAttach', {
  group = lsp_group,
  callback = function(ev)
    local function map(lhs, rhs, desc)
      vim.keymap.set('n', lhs, rhs, {
        buf = ev.buf,
        silent = true,
        desc = desc,
      })
    end

    map('gd', vim.lsp.buf.definition, 'Definition')
    map('gD', vim.lsp.buf.declaration, 'Declaration')
  end,
})

autocmd('FileType', {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
