require('blink.cmp').setup({
  keymap = { preset = 'super-tab' },
  appearance = {
    nerd_font_variant = 'mono',
  },
  completion = {
    trigger = { show_in_snippet = false },
    ghost_text = { enabled = true },
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  fuzzy = { implementation = 'prefer_rust_with_warning' },
})
