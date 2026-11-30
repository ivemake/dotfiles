-- Disable built-in plugins that are not used by this configuration.
vim.g.loaded_gzip = 1
vim.g.loaded_matchit = 1
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_remote_plugins = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_tutor_mode_plugin = 1
vim.g.loaded_zipPlugin = 1

-- Keep Treesitter parsers in sync whenever the plugin is installed or updated.
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    local name, kind = event.data.spec.name, event.data.kind
    if name ~= 'nvim-treesitter' or (kind ~= 'install' and kind ~= 'update') then
      return
    end

    if not event.data.active then
      vim.cmd.packadd('nvim-treesitter')
    end
    require('nvim-treesitter.install').update({ with_sync = true })
  end,
})

local gh = function(repo)
  return 'https://github.com/' .. repo
end

vim.pack.add({
  { src = gh('saghen/blink.cmp'), version = vim.version.range('1.*') },
  gh('rafamadriz/friendly-snippets'),
  gh('andymass/vim-matchup'),
  gh('lewis6991/gitsigns.nvim'),
  gh('neovim/nvim-lspconfig'),
  gh('stevearc/conform.nvim'),
  gh('mfussenegger/nvim-lint'),
  gh('kevinhwang91/nvim-bqf'),
  gh('folke/snacks.nvim'),
  gh('nvim-treesitter/nvim-treesitter'),
  gh('wtfox/luna.nvim'),
  gh('nvim-mini/mini.files'),
  gh('nvim-mini/mini.icons'),
  gh('nvim-mini/mini.statusline'),
  gh('nvim-mini/mini.pairs'),
  gh('nvim-mini/mini.tabline'),
  gh('kylechui/nvim-surround'),
})
