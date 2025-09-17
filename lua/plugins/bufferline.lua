return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = "nvim-tree/nvim-web-devicons",

	lazy = false,

	init = function()
		vim.opt.termguicolors = true
	end,

	opts = {
		options = {
			indicator = {
				style = "none",
			},
			offsets = {
				{
					filetype = "snacks_layout_box",
					separator = true,
				},
			},
		},
	},

	keys = {
		{ "H", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
		{ "L", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
		{ "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffer" },
		{ "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin current buffer" },
	},
}
