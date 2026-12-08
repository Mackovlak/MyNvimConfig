vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
-- Treesitter-based folding
vim.o.foldmethod = "expr"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- Optional: start with all folds open
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true

vim.o.foldcolumn = "1"
vim.o.fillchars = "fold: ,foldopen:-,foldclose:+,foldsep: "

-- Fixing Tab and space indentation
vim.opt.expandtab = true   -- Converts tabs to spaces
vim.opt.tabstop = 2        -- Makes a tab look like 2 spaces width
vim.opt.shiftwidth = 2     -- Indents by 2 spaces

-- 1. Smart Case Search
-- 'ignorecase' must be on for 'smartcase' to work.
vim.opt.ignorecase = true -- Ignore case by default (searching 'foo' finds 'Foo')
vim.opt.smartcase = true  -- Switch to case-sensitive if you type a capital (searching 'Foo' finds only 'Foo')

-- 2. No Wrap
vim.opt.wrap = false
