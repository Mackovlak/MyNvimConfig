require("config.options")
require("config.keybinds")
require("config.lazy")

-- Auto-save when Neovim loses focus or after a short period of inactivity
-- vim.api.nvim_create_autocmd({"FocusLost", "CursorHold"}, {
--   pattern = "*",
--   command = "silent! write",
-- })

-- Auto-save when leaving the buffer (when switching files)
-- vim.api.nvim_create_autocmd("BufLeave", {
--   pattern = "*",
--   command = "silent! write",
-- })

