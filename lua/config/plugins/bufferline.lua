return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers",
        numbers = "none",
        diagnostics = "nvim_lsp",
        separator_style = "slant",
        show_buffer_close_icons = true,
        show_close_icon = false,
        always_show_bufferline = true,
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            text_align = "left",
            separator = true,
          },
        },
      },
    })

    vim.keymap.set("n", "<S-l>", ":BufferLineCycleNext<CR>", { silent = true })
    vim.keymap.set("n", "<S-h>", ":BufferLineCyclePrev<CR>", { silent = true })
    vim.keymap.set("n", "<leader>bd", ":bd<CR>", { silent = true })
  end,
}
