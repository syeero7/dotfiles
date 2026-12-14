-- @type vim.lsp.Config
return {
  settings = {
    gopls = {
      ["build.templateExtensions"] = { ".tmpl", ".gotmpl" },
    },
  },
}
