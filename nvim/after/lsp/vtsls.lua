local config = {
  filetypes = { 'typescript', 'javascript', 'javascriptreact', 'typescriptreact' },
}

local path = vim.env.VUE_TS_PLUGIN_PATH
local stat = path and path ~= '' and vim.uv.fs_stat(path)
if stat and stat.type == 'directory' then
  table.insert(config.filetypes, 'vue')
  config.settings = {
    vtsls = {
      tsserver = {
        globalPlugins = {
          {
            name = '@vue/typescript-plugin',
            location = path,
            languages = { 'vue' },
            configNamespace = 'typescript',
          },
        },
      },
    },
  }
end

return config
