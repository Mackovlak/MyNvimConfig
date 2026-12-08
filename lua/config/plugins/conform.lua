return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("conform").setup({
      formatters_by_ft = {
        javascript = { "prettierd", "prettier" },
        typescript = { "prettierd", "prettier" },
        javascriptreact = { "prettierd", "prettier" },
        typescriptreact = { "prettierd", "prettier" },
        json = { "prettierd", "prettier" },
        css = { "prettierd", "prettier" },
        html = { "prettierd", "prettier" },
        lua = { "stylua" },
      },
    })

    vim.keymap.set("n", "<leader>f", function()
      require("conform").format({ async = true, lsp_fallback = true })
    end, { desc = "Format buffer" })

    vim.keymap.set("v", "<leader>f", function()
      local conform = require("conform")
      local start_pos = vim.api.nvim_buf_get_mark(0, "<")
      local end_pos = vim.api.nvim_buf_get_mark(0, ">")

      conform.format({
        lsp_fallback = true,
        async = true,
        range = {
          start = { start_pos[1], start_pos[2] },
          ["end"] = { end_pos[1], end_pos[2] },
        },
      })
    end, { desc = "Format selection" })
  end,
}
