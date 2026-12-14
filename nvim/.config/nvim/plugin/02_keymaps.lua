-- disable LSP default keymaps
for _, k in ipairs({ "gra", "gri", "grr", "grn", "grt", "grx" }) do
  pcall(vim.keymap.del, { "n", "v" }, k)
end

Config.leader_group_clues = {
  { mode = 'n', keys = '<Leader>b', desc = 'Buffer' },
  { mode = 'n', keys = '<Leader>f', desc = 'Fuzzy Find' },
  { mode = 'n', keys = '<Leader>c', desc = 'Code' },
  { mode = 'n', keys = '<Leader>q', desc = 'Session' },
  { mode = 'n', keys = '<Leader>w', desc = 'Window' },
  { mode = 'n', keys = '<Leader>o', desc = 'Other' },
}

local map = vim.keymap.set

local diagnostics = {
  { name = "Diagnostic", key = "d" },
  { severity = "ERROR",  key = "e", name = "Error" },
  { severity = "WARN",   key = "w", name = "Warning" },
  { severity = "INFO",   key = "i", name = "Information" },
}

for _, item in ipairs(diagnostics) do
  local severity = item.severity and vim.diagnostic.severity[item.severity] or nil
  local toNext = function() vim.diagnostic.jump({ count = 1, float = true, severity = severity }) end
  local toPrev = function() vim.diagnostic.jump({ count = -1, float = true, severity = severity }) end

  map("n", "]" .. item.key, toNext, { desc = "Next " .. item.name })
  map("n", "[" .. item.key, toPrev, { desc = "Previous " .. item.name })
end

map("n", "<Esc>", "<cmd>nohlsearch<CR>")

map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>ba", ":b#<CR>", { desc = "Alternate" })
map("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bq", ":bdelete<CR>", { desc = "Close buffer" })
map("n", "<leader>bo", ":%bdelete | edit# | bdelete# | normal `\"<CR><esc>",
  { desc = "Close other buffers", silent = true })
map("n", "<leader>bs", function()
  vim.api.nvim_win_set_buf(0, vim.api.nvim_create_buf(true, true))
end, { desc = "Scratch buffer" })

map("n", "<leader>ce", vim.diagnostic.open_float, { desc = "Show diagnostic" })
map("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
map("n", "<leader>cr", vim.lsp.buf.rename, { desc = "Code rename" })
map("n", "<leader>cw", vim.lsp.buf.workspace_diagnostics, { desc = "Workspace diagnostics" })
map("n", "<leader>cs", "<Cmd>Git diff --cached -- %<CR>", { desc = "Staged diff" })
map("n", "<leader>cd", "<Cmd>Git diff -- %<CR>", { desc = "Diff" })
map("n", "<leader>cu", function()
  vim.cmd("packadd nvim.undotree")
  require("undotree").open()
end, { desc = "Undo Tree" })

map("n", "<S-k>", vim.lsp.buf.hover, { desc = "Hover Documentation" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Goto Definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "Goto References" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Goto Implementation" })
map("n", "gt", vim.lsp.buf.type_definition, { desc = "Goto Type Definition" })
map("n", "gx", vim.lsp.codelens.run, { desc = "Run Codelens" })

map("n", "<leader>ou", ":packupdate<CR>", { desc = "Update plugins" })
map("n", "<leader>od", "<Cmd>lua MiniDiff.toggle_overlay()<CR>", { desc = "Toggle diff overlay" })
map("n", "<leader>os", "<Cmd>lua MiniGit.show_at_cursor()<CR>", { desc = "Diff at cursor" })
map("n", "<leader>oc", string.format('<Cmd>edit %s<CR>', vim.fn.stdpath('config')), { desc = "Edit Config" })
map("n", "<leader>oh", "<Cmd>lua MiniNotify.show_history()<CR>", { desc = "Notifications" })
map("n", "<leader>ol", function()
  vim.cmd(vim.fn.getloclist(0, { winid = true }).winid ~= 0 and 'lclose' or 'lopen')
end, { desc = "Location list" })
map("n", "<leader>oq", function()
  vim.cmd(vim.fn.getqflist({ winid = true }).winid ~= 0 and 'cclose' or 'copen')
end, { desc = "Quickfix list" })

map("n", "<leader>e", "<cmd>lua MiniFiles.open()<CR>", { desc = "Explore" })
map("n", "<leader>E", "<Cmd>lua MiniFiles.open(vim.api.nvim_buf_get_name(0))<CR>", { desc = "Explore (file dir)" })
map("n", "<leader><leader>", "<Cmd>Pick files<CR>", { desc = "Files" })
map("n", "<leader>/", "<Cmd>Pick grep_live<CR>", { desc = "Grep live" })

map("n", "<leader>fb", "<cmd>Pick buffers<CR>", { desc = "Buffers" })
map("n", "<leader>fh", "<Cmd>Pick help<CR>", { desc = "Help" })
map("n", "<leader>fr", "<Cmd>Pick resume<CR>", { desc = "Resume" })
map("n", "<leader>f/", "<Cmd>Pick history scope=\"/\"<CR>", { desc = "\"/\" history" })
map("n", "<leader>f:", "<Cmd>Pick history scope=\":\"<CR>", { desc = "\":\" history" })
map("n", "<leader>fa", "<Cmd>Pick git_hunks path=\"%\" scope=\"staged\"<CR>", { desc = "Staged hunks" })
map("n", "<leader>fm", "<Cmd>Pick git_hunks path=\"%\"<CR>", { desc = "Modified hunks" })
map("n", "<leader>fd", "<Cmd>Pick diagnostic scope=\"current\"<CR>", { desc = "Diagnostics" })
map("n", "<leader>fs", "<Cmd>Pick lsp scope=\"document_symbol\"<CR>", { desc = "Symbols" })
map("n", "<leader>fR", "<Cmd>Pick lsp scope=\"references\"<CR>", { desc = "References" })

map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })
map("n", "<A-a>", "ggVG", { noremap = true, silent = true, desc = "Select all" })

map("v", "<", "<gv", { silent = true })
map("v", ">", ">gv", { silent = true })

map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

map("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
map("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
map("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
map("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })
map("v", "J", ":move '>+1<CR>gv=gv", { desc = "Move Block Down" })
map("v", "K", ":move '<-2<CR>gv=gv", { desc = "Move Block Up" })

map("n", "<leader>qq", "<cmd>q<CR>", { desc = "Quit", silent = true })
map("n", "<leader>qs", "<cmd>wq<CR>", { desc = "Save and Quit", silent = true })
map("n", "<leader>qd", "<Cmd>lua MiniSessions.select('delete')<CR>", { desc = "Delete Sessions" })
map("n", "<leader>ql", "<Cmd>lua MiniSessions.select('read')<CR>", { desc = "List Sessions" })
map("n", "<leader>qr", "<cmd>lua MiniSessions.restart()<CR>", { desc = "Restart" })
map("n", "<leader>qu", "<cmd>lua MiniSessions.write()<CR>", { desc = "Update Session" })
map("n", "<leader>qn", '<cmd>lua vim.ui.input({prompt="Session name: "},MiniSessions.write)<CR>',
  { desc = "New Session" })

map("n", "<leader>wa", "<C-W>p", { desc = "Alternate", remap = true })
map("n", "<leader>wq", "<C-W>c", { desc = "Close Window", remap = true })
map("n", "<leader>wh", "<C-W>s", { desc = "Split Horizontal", remap = true })
map("n", "<leader>wv", "<C-W>v", { desc = "Split Vertical", remap = true })

-- remap "p" in visual mode to delete the highlighted text without overwriting your yanked/copied text, and then paste the content from the unnamed register.
map("v", "p", '"_dP', { noremap = true, silent = true })
