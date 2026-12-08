local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "nvim-lua/plenary.nvim" }, -- utility library, no config needed

  -- Colorscheme
  require("config.plugins.colors"),

  -- Fuzzy finding / navigation
  require("config.plugins.telescope"),
  require("config.plugins.fzf"),
  require("config.plugins.harpoon"),

  -- LSP, completion, treesitter
  require("config.plugins.lsp"),
  require("config.plugins.treesitter"),
  require("config.plugins.conform"),

  -- UI
  require("config.plugins.lualine"),
  require("config.plugins.bufferline"),
  require("config.plugins.nvim-tree"),
  require("config.plugins.toggleterm"),
  require("config.plugins.ufo"),

  -- Markdown
  require("config.plugins.render-markdown"),

  -- Git
  require("config.plugins.fugitive"),
  require("config.plugins.gitsigns"),
  require("config.plugins.diffview"),
  require("config.plugins.neogit"),
  require("config.plugins.octo"),
})
