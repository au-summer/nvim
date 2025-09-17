return {
	"subnut/nvim-ghost.nvim",
	init = function()
		vim.g.nvim_ghost_server_port = 4002
		vim.g.nvim_ghost_autostart = 0
	end,

	keys = {
		{ "<leader>cg", "<cmd>GhostTextStart<cr>", desc = "Start GhostText Server" },
	},
}
