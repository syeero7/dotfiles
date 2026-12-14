vim.g.mapleader = " "
vim.g.maplocalleader = " "

Config.now(function()
  vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
  vim.cmd.colorscheme("tokyonight-moon")
end)


vim.o.number                     = true                             -- Line numbers
vim.o.relativenumber             = true                             -- Relative line numbers
vim.o.cursorline                 = true                             -- Highlight current line
vim.o.wrap                       = false                            -- Don't wrap lines
vim.o.scrolloff                  = 10                               -- Keep 10 lines above/below cursor
vim.o.sidescrolloff              = 10                               -- Keep 10 columns left/right of cursor
vim.o.tabstop                    = 2                                -- Tab width
vim.o.shiftwidth                 = 2                                -- Indent width
vim.o.softtabstop                = 2                                -- Soft tab stop
vim.o.expandtab                  = true                             -- Use spaces instead of tabs

vim.o.smartindent                = true                             -- Smart auto-indenting
vim.o.autoindent                 = true                             -- Copy indent from current line

vim.o.ignorecase                 = true                             -- Case insensitive search
vim.o.smartcase                  = true                             -- Case sensitive if uppercase in search
vim.o.hlsearch                   = true                             -- Highlight search results
vim.o.incsearch                  = true                             -- Show matches as you type

vim.o.termguicolors              = true                             -- Enable 24-bit colors
vim.o.signcolumn                 = "yes"                            -- Always show sign column
vim.o.showmatch                  = true                             -- Highlight matching brackets
vim.o.matchtime                  = 2                                -- How long to show matching bracket
vim.o.cmdheight                  = 1                                -- Command line height
vim.o.showmode                   = false                            -- Don't show mode in command line
vim.o.pumheight                  = 10                               -- Popup menu height
vim.o.pumblend                   = 10                               -- Popup menu transparency
vim.o.pummaxwidth                = 60                               -- cap completion popup width
vim.o.winblend                   = 0                                -- Floating window transparency
vim.o.complete                   = '.,w,b,kspell'                   -- Use less sources
vim.o.completeopt                = 'menuone,noselect,fuzzy,nosort'  -- Use custom behavior
vim.o.completetimeout            = 100                              -- Limit sources delay
-- vim.o.completeopt = "menu,menuone,noselect,popup" -- popup shows completionItem/resolve preview
vim.o.conceallevel               = 2                                -- Hide * markup for bold and italic, but not markers with substitutions
vim.o.confirm                    = true                             -- Confirm to save changes before exiting modified buffer
vim.o.concealcursor              = ""                               -- Don't hide cursor line markup
vim.o.synmaxcol                  = 300                              -- Syntax highlighting limit
vim.o.ruler                      = false                            -- Disable the default ruler
vim.o.winminwidth                = 5                                -- Minimum window width
vim.o.inccommand                 = "split"
vim.o.shada                      = "'100,<50,s10,:1000,/100,@100,h" -- Limit ShaDa file (for startup)

vim.o.backup                     = false                            -- Don't create backup files
vim.o.writebackup                = false                            -- Don't create backup before writing
vim.o.swapfile                   = false                            -- Don't create swap files
vim.o.undofile                   = true                             -- Persistent undo
vim.o.undolevels                 = 10000
vim.o.updatetime                 = 250
vim.o.timeoutlen                 = 1000               -- Which-key delay
vim.o.ttimeoutlen                = 0                  -- Key code timeout
vim.o.autoread                   = true               -- Auto reload files changed outside vim
vim.o.autowrite                  = false              -- Don't auto save
vim.o.hidden                     = true               -- Allow hidden buffers
vim.o.errorbells                 = false              -- No error bells
vim.o.backspace                  = "indent,eol,start" -- Better backspace behavior
vim.o.autochdir                  = false              -- Don't auto change directory
vim.o.selection                  = "exclusive"        -- Selection behavior
vim.o.mouse                      = "a"                -- Enable mouse support
vim.o.modifiable                 = true               -- Allow buffer modifications
vim.o.encoding                   = "UTF-8"            -- Set encoding
vim.o.virtualedit                = "block"            -- Allow cursor to move where there is no text in visual block mode
vim.o.smoothscroll               = false
vim.wo.foldmethod                = "manual"
vim.o.foldlevel                  = 99         -- Start with all folds open
vim.o.formatoptions              = "jcroqlnt" -- tcqj
vim.o.nrformats                  = "unsigned"
vim.o.grepformat                 = "%f:%l:%c:%m"
vim.o.grepprg                    = "rg --vimgrep --no-heading --smart-case"
vim.o.splitbelow                 = true -- Horizontal splits go below
vim.o.splitright                 = true -- Vertical splits go right
vim.o.splitkeep                  = "screen"
vim.o.wildmenu                   = true
vim.o.wildmode                   = "longest:full,full"
vim.o.redrawtime                 = 10000
vim.o.maxmempattern              = 20000
vim.g.autoformat                 = true
vim.g.trouble_lualine            = true
vim.o.winborder                  = "rounded"
vim.o.pumborder                  = "rounded"
vim.o.messagesopt                = "hit-enter,history:500,progress:c"
vim.o.jumpoptions                = "view"
vim.o.laststatus                 = 3    -- global statusline
vim.o.linebreak                  = true -- Wrap lines at convenient points
vim.o.list                       = true
vim.o.listchars                  = { tab = "» ", trail = "·", nbsp = "␣", }
vim.o.shiftround                 = true                                 -- Round indent
vim.o.shiftwidth                 = 2                                    -- Size of an indent
vim.g.markdown_recommended_style = 0
local undodir                    = vim.fn.stdpath("data") .. "/undodir" -- Undo directory
vim.o.undodir                    = undodir
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end

local nowrap_cmnt = function() vim.cmd('setlocal formatoptions-=c formatoptions-=o') end
Config.new_autocmd('FileType', nil, nowrap_cmnt, "Proper 'formatoptions'")

vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.shortmess = "WICc"
vim.o.path = "**" -- include subdirectories in search
vim.o.wildignore = "*.o,*.obj,*.pyc,*.class,*.jar"
vim.o.diffopt = "linematch:60,indent-heuristic,inline:char"

vim.o.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
}

-- Enable all filetype plugins and syntax (if not enabled, for better startup)
vim.cmd('filetype plugin indent on')
if vim.fn.exists('syntax_on') ~= 1 then vim.cmd('syntax enable') end


vim.filetype.add({
  extension = {
    env = "dotenv",
    txt = "markdown",
  },
  filename = {
    [".env"] = "dotenv",
    ["env"] = "dotenv",
  },
  pattern = {
    ["[jt]sconfig.*.json"] = "jsonc",
    ["%.env%.[%w_.-]+"] = "dotenv",
  },
})
