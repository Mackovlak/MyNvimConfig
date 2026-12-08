return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("nvim-tree").setup({
      view = {
        width = 30,
        side = "left",
      },
      sort = {
        sorter = "case_sensitive",
      },
      filters = {
        -- Show dotfiles (.env, .gitignore, etc.) and git-ignored files
        -- instead of hiding them.
        dotfiles = false,
        git_ignored = false,
      },
    })
  end,
}
