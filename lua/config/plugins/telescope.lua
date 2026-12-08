-- Directories ripgrep should never descend into. Passing these as --glob
-- excludes means rg skips them during the walk (fast), unlike
-- file_ignore_patterns which only filters results after they are found.
local excluded_dirs = {
  ".git",
  "node_modules",
  ".next",
  ".nuxt",
  ".svelte-kit",
  ".turbo",
  ".cache",
  "dist",
  "build",
  "out",
  "coverage",
  "target",
  "vendor",
  "__pycache__",
  ".venv",
  "venv",
  ".dart_tool",
  ".pub-cache",
  ".gradle",
  ".idea",
}

local function exclude_globs()
  local args = {}
  for _, dir in ipairs(excluded_dirs) do
    table.insert(args, "--glob")
    table.insert(args, "!**/" .. dir .. "/**")
  end
  return args
end

return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      defaults = {
        -- Safety net for pickers that don't go through rg (buffers, oldfiles...).
        file_ignore_patterns = { "%.git/", "node_modules/", "%.lock$", "package%-lock%.json" },
        preview = { treesitter = false },
      },
      pickers = {
        find_files = {
          -- Show dotfiles (.env, etc.) and files excluded by .gitignore,
          -- but skip the heavy directories listed above.
          hidden = true,
          no_ignore = true,
          find_command = vim.list_extend({ "rg", "--files" }, exclude_globs()),
        },
        live_grep = {
          additional_args = exclude_globs,
        },
      },
    })

    local builtin = require("telescope.builtin")
    vim.keymap.set("n", "<leader>ff", builtin.find_files)
    vim.keymap.set("n", "<leader>fg", builtin.live_grep)
    vim.keymap.set("n", "<leader>fb", builtin.buffers)
    vim.keymap.set("n", "<leader>fh", builtin.help_tags)
  end,
}
