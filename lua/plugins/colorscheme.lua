return {
	"JoosepAlviste/palenightfall.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		color_overrides = {
			-- Add color overrides here
			background = "#292D3E",
			background_darker = "#292D3E",
		},

		highlight_overrides = {
			-- Add highlight overrides here
		},
	},

	config = function()
		require("palenightfall").setup({
			color_overrides = {
				-- Add color overrides here
				background = "#292D3E",
				background_darker = "#292D3E",
			},

			highlight_overrides = {
				-- Add highlight overrides here
			},
		})

		vim.cmd([[colorscheme palenightfall]])
	end,
}
