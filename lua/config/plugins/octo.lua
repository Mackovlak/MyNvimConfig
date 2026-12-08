return {
  "pwntester/octo.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("octo").setup()

    vim.keymap.set("n", "<leader>opl", ":Octo pr list<CR>", { silent = true })
    vim.keymap.set("n", "<leader>opc", ":Octo pr checkout ", { silent = false })
    vim.keymap.set("n", "<leader>ors", ":Octo review start<CR>", { silent = true })
    vim.keymap.set("n", "<leader>ora", ":Octo review submit<CR>", { silent = true })
    vim.keymap.set("n", "<leader>opm", ":Octo pr merge<CR>", { silent = true })
  end,
}
