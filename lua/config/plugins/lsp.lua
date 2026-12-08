-- lua/config/plugins/lsp.lua
return {
  "neovim/nvim-lspconfig",
  dependencies = {
    -- LSP management
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",

    -- Completion core + sources
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-nvim-lua",

    -- Snippets
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",
    "rafamadriz/friendly-snippets", -- huge VSCode-style snippets pack

    -- Nice for JSX/Tailwind
    "windwp/nvim-autopairs",
    "windwp/nvim-ts-autotag",

    -- Optional: Tailwind class color preview inside cmp
    "roobert/tailwindcss-colorizer-cmp.nvim",
  },

  config = function()
    ---------------------------------------------------------------------------
    -- Mason: install / manage LSP servers
    ---------------------------------------------------------------------------
    local mason = require("mason")
    mason.setup()

    local mason_lsp = require("mason-lspconfig")
    mason_lsp.setup({
      ensure_installed = {
        "lua_ls",
        "ts_ls",       -- or "tsserver" if your lspconfig is older
        "tailwindcss",
      },
      automatic_installation = true,
      automatic_enable = false, -- we call vim.lsp.enable ourselves
    })

    ---------------------------------------------------------------------------
    -- Snippets: LuaSnip + friendly-snippets (VSCode-style)
    ---------------------------------------------------------------------------
    local luasnip = require("luasnip")

    -- Load all snippets from rafamadriz/friendly-snippets
    require("luasnip.loaders.from_vscode").lazy_load()

    ---------------------------------------------------------------------------
    -- nvim-cmp: completion engine
    ---------------------------------------------------------------------------
    local cmp = require("cmp")
    local cmp_lsp = require("cmp_nvim_lsp")

    local capabilities = cmp_lsp.default_capabilities()

    -- Autopairs integration (auto close () "" '' etc after completion)
    local autopairs_ok, cmp_autopairs = pcall(require, "nvim-autopairs.completion.cmp")
    if autopairs_ok then
      require("nvim-autopairs").setup({})
      cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end

    -- Optional: Tailwind colorized preview in completion
    local tailwind_ok, tw_colorizer_cmp = pcall(require, "tailwindcss-colorizer-cmp")
    if tailwind_ok then
      tw_colorizer_cmp.setup({
        -- leave empty for sane defaults
      })
    end

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },

      mapping = cmp.mapping.preset.insert({
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<CR>"] = cmp.mapping.confirm({ select = true }),

        ["<Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_next_item()
          elseif luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),

        ["<S-Tab>"] = cmp.mapping(function(fallback)
          if cmp.visible() then
            cmp.select_prev_item()
          elseif luasnip.jumpable(-1) then
            luasnip.jump(-1)
          else
            fallback()
          end
        end, { "i", "s" }),
      }),

      completion = {
        keyword_length = 2,
      },

      performance = {
        debounce = 80,
        throttle = 60,
      },

      -- Sources: LSP + snippets + buffer + path
      sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
      }, {
        { name = "buffer" },
        { name = "path" },
      }),

      -- Hook tailwindcss-colorizer-cmp into formatting if available
      formatting = tailwind_ok and {
        format = tw_colorizer_cmp.formatter,
      } or nil,
    })

    ---------------------------------------------------------------------------
    -- Tree-sitter extras for JSX / HTML tags
    ---------------------------------------------------------------------------
    local autotag_ok = pcall(require, "nvim-ts-autotag")
    if autotag_ok then
      require("nvim-ts-autotag").setup({})
    end

    ---------------------------------------------------------------------------
    -- Common on_attach for all LSPs
    ---------------------------------------------------------------------------
    local on_attach = function(client, bufnr)
	    -- DISABLE formatting for ts_ls (tsserver) so Prettier handles it
    if client.name == "ts_ls" then
        client.server_capabilities.documentFormattingProvider = false
    end
	    
      local map = function(mode, lhs, rhs)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, noremap = true, silent = true })
      end

      map("n", "K", vim.lsp.buf.hover)
      map("n", "gd", vim.lsp.buf.definition)
      map("n", "gD", vim.lsp.buf.declaration)
      map("n", "gi", vim.lsp.buf.implementation)
      map("n", "gr", vim.lsp.buf.references)
      map("n", "<leader>rn", vim.lsp.buf.rename)
      map("n", "<leader>ca", vim.lsp.buf.code_action)
    end

    ---------------------------------------------------------------------------
    -- Lua: lua_ls
    ---------------------------------------------------------------------------
    vim.lsp.config("lua_ls", {
      capabilities = capabilities,
      on_attach = on_attach,
      settings = {
        Lua = {
          runtime = {
            version = "LuaJIT",
          },
          diagnostics = {
            globals = { "vim" },
          },
          workspace = {
            library = vim.api.nvim_get_runtime_file("", true),
            checkThirdParty = false,
          },
          telemetry = { enable = false },
        },
      },
    })

    ---------------------------------------------------------------------------
    -- JS / TS / React: ts_ls (or tsserver)
    ---------------------------------------------------------------------------
    vim.lsp.config("ts_ls", {
      capabilities = capabilities,
      on_attach = on_attach,
      filetypes = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
      },
      root_markers = {
        "tsconfig.json",
        "jsconfig.json",
        "package.json",
        ".git",
      },
      settings = {
        javascript = {
          suggest = { completeFunctionCalls = true },
        },
        typescript = {
          suggest = { completeFunctionCalls = true },
        },
      },
    })

    ---------------------------------------------------------------------------
    -- TailwindCSS LSP: class completion in JSX/TSX/HTML
    ---------------------------------------------------------------------------
    vim.lsp.config("tailwindcss", {
      capabilities = capabilities,
      on_attach = on_attach,
      filetypes = {
        "astro",
        "html",
        "css",
        "scss",
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "vue",
      },
      root_markers = {
        "tailwind.config.js",
        "tailwind.config.cjs",
        "tailwind.config.ts",
        "postcss.config.js",
        "package.json",
        ".git",
      },
      -- Optional: better class detection for JSX/TSX
      settings = {
        tailwindCSS = {
          experimental = {
            classRegex = {
              "tw`([^`]*)", -- tw`mt-2`
              'tw="([^"]*)', -- <div tw="mt-2">
              'tw\\(([^(]*)\\)', -- tw(mt-2)
              "className\\s*[:=]\\s*\"([^\"]*)\"", -- className: "mt-2"
              "className\\s*[:=]\\s*'([^']*)'", -- className: 'mt-2'
              "className\\s*[:=]\\s*`([^`]*)`", -- className: `mt-2`
            },
          },
        },
      },
    })

    ---------------------------------------------------------------------------
    -- Enable all configured servers
    ---------------------------------------------------------------------------
    vim.lsp.enable({ "lua_ls", "ts_ls", "tailwindcss" })
  end,
}


