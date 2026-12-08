return {
  "NeogitOrg/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "sindrets/diffview.nvim",
    "nvim-telescope/telescope.nvim",
  },
  config = function()
    local neogit = require("neogit")

    neogit.setup({
      disable_hint = true,
      disable_commit_confirmation = false,
      integrations = {
        diffview = true,
        telescope = true,
      },
    })

    -- Open Neogit like a "Source Control" tab
    vim.keymap.set("n", "<leader>gs", function()
      neogit.open({ kind = "tab" })
    end, { desc = "Open Neogit (Source Control)" })
  end,
}
