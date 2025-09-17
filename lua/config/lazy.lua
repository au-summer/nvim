-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- For persistent undo
vim.opt.undofile = true

----------------------------------------

local opt = vim.opt

-- System Clipboard
opt.clipboard = "unnamedplus"

-- Line Wrapping
opt.wrap = true
opt.breakindent = true
opt.linebreak = true

-- Indentation
opt.shiftwidth = 4
opt.tabstop = 4

-- No relative line numbers
opt.relativenumber = false

----------------------------------------

local keymap = vim.keymap

-- GENERAL

-- Delete without yanking
keymap.set({ "n", "x" }, "x", '"_x')

-- NORMAL MODE

-- Long scroll
keymap.set("n", "<C-d>", "20j")
keymap.set("n", "<C-u>", "20k")

-- Move by visual lines with j and k
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")

-- Move around windows
keymap.set("n", "<C-h>", "<C-w>h")
keymap.set("n", "<C-j>", "<C-w>j")
keymap.set("n", "<C-k>", "<C-w>k")
keymap.set("n", "<C-l>", "<C-w>l")

-- Split windows
keymap.set("n", "<leader>|", "<C-w>v")
keymap.set("n", "<leader>-", "<C-w>s")

-- Save file
keymap.set("n", "<leader><CR>", ":w<CR>")

-- Quit Neovim
keymap.set("n", "<leader>qq", ":qa<CR>")

-- Select all
keymap.set("n", "<C-a>", function()
	vim.api.nvim_feedkeys("ggVG", "n", true)
end)

-- Duplicate line and comment the first line
keymap.set("n", "cc", "yygccp", { remap = true, desc = "Duplicate and comment" })

-- ASCII art by figlet
keymap.set("n", "<leader>af", ":.!figlet<CR>", { desc = "ASCII art by figlet" })

-- INSERT MODE
keymap.set("i", "jk", "<Esc>")

----------------------------------------

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- import your plugins
		{ import = "plugins" },
	},
	-- Configure any other settings here. See the documentation for more details.
	-- colorscheme that will be used when installing plugins.
	install = { colorscheme = { "habamax" } },
	-- automatically check for plugin updates
	checker = { enabled = true },
})
