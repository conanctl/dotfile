-- set leader key
vim.g.mapleader = " "

-- plugin manager
require("config.lazy")
	-- current plugins installed:
	-- 	onedark
	-- 	telescope

-- enable keybindings
require("config.keymaps")

-- set relative line numbers
vim.opt.relativenumber = true
