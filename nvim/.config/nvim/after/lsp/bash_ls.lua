-- @type vim.lsp.Config

return {
  cmd = { os.getenv("BASH_LS_PATH"),
    "--log-file", vim.env.HOME .. "/bash_ls.log",
    "--command-help", vim.env.HOME .. "/bash_ls_commands.jsonl",
  },
  -- init_options = {
  --   log_file = vim.env.HOME .. "/bash_ls.log",
  --   commands = vim.env.HOME .. "/bash_ls_commands.jsonl",
  -- },
  filetypes = { "bash", "sh" },
  root_markers = { '.git' },
}
