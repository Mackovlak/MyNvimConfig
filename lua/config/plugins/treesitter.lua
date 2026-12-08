-- lua/plugins/treesitter.lua
return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter.configs").setup({
			-- core modules
			highlight = { enable = true },
			indent = { 
			    enable = true,
			    disable = { "javascript", "typescript", "tsx" },
			},
			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<CR>",
					node_incremental = "<CR>",
					node_decremental = "<BS>",
					scope_incremental = "<TAB>",
				},
			},

			-- parsers
			ensure_installed = {
				"lua",
				"vim",
				"vimdoc",
				"query",
				"bash",
				"python",
				"json",
				"markdown",
				"markdown_inline",
				"javascript",
				"typescript",
				"tsx", -- For TypeScript with React (TSX)
				"html",
				"css",
			},

			auto_install = false,

			-- these three are what your TSConfig type warning was about
			modules = {},
			sync_install = false,
			ignore_install = {},
		})

		-- Compat shim: nvim-treesitter is archived/unmaintained, and Neovim
		-- 0.12 removed the `all = false` query option it relied on, so
		-- captures now always arrive as `TSNode[]` instead of a single
		-- TSNode. That crashes nvim-treesitter's markdown fenced-code-block
		-- language directive (and the HTML <script type> one) on every
		-- parse, which in turn breaks markdown treesitter highlighting and
		-- any plugin (e.g. render-markdown.nvim) that parses markdown.
		-- Re-register array-safe versions of just those two directives.
		local ts_query = vim.treesitter.query
		local function first_node(captured)
			return type(captured) == "table" and captured[1] or captured
		end

		local html_script_type_languages = {
			["importmap"] = "json",
			["module"] = "javascript",
			["application/ecmascript"] = "javascript",
			["text/ecmascript"] = "javascript",
		}
		local non_filetype_match_injection_language_aliases = {
			ex = "elixir",
			pl = "perl",
			sh = "bash",
			uxn = "uxntal",
			ts = "typescript",
		}
		local function get_parser_from_markdown_info_string(alias)
			local match = vim.filetype.match({ filename = "a." .. alias })
			return match or non_filetype_match_injection_language_aliases[alias] or alias
		end

		ts_query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
			local node = first_node(match[pred[2]])
			if not node then
				return
			end
			local alias = vim.treesitter.get_node_text(node, bufnr):lower()
			metadata["injection.language"] = get_parser_from_markdown_info_string(alias)
		end, { force = true })

		ts_query.add_directive("set-lang-from-mimetype!", function(match, _, bufnr, pred, metadata)
			local node = first_node(match[pred[2]])
			if not node then
				return
			end
			local value = vim.treesitter.get_node_text(node, bufnr)
			local configured = html_script_type_languages[value]
			if configured then
				metadata["injection.language"] = configured
			else
				local parts = vim.split(value, "/", {})
				metadata["injection.language"] = parts[#parts]
			end
		end, { force = true })
	end,
}
