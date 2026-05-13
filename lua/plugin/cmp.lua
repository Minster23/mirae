return {
	{
		"saghen/blink.cmp",
		version = "*",
		event = "InsertEnter",
		dependencies = {
			"L3MON4D3/LuaSnip",
			"rafamadriz/friendly-snippets",
		},
		opts = {
			keymap = {
				preset = "default",
				["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
				["<CR>"] = { "accept", "fallback" },
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
				["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = {
					auto_show = true,
				},
				ghost_text = {
					enabled = true,
				},
				menu = {
					border = "rounded",
				},
			},

			-- 🔥 THIS is what matters
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},

			snippets = {
				preset = "luasnip",
			},
		},

		config = function(_, opts)
			require("blink.cmp").setup(opts)

			-- load VSCode-style snippets (important for JS/TS/React/Python)
			require("luasnip.loaders.from_vscode").lazy_load()
		end,
	},
}
