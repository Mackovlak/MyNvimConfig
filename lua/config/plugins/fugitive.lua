return {
  "tpope/vim-fugitive",
  config = function()
    vim.keymap.set("n", "<leader>gd", ":Gdiffsplit<CR>", { silent = true })
    vim.keymap.set("n", "<leader>gb", ":Gblame<CR>", { silent = true })
  end,
}
