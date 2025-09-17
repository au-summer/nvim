return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = {
			c = { "clang_format" },
			cpp = { "clang_format" },
			lua = { "stylua" },
			python = { "ruff" },
			json = { "prettier" },
			jsonc = { "prettier" },
			go = { "gofmt" },
		},

		formatters = {
			clang_format = {
				prepend_args = { "--style=file", "--fallback-style=Microsoft" },
			},
		},

		format_on_save = {
			-- These options will be passed to conform.format()
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	},
}
