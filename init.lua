-- Entry point. Loads modular config under lua/config and lua/plugins.

-- Leader keys MUST be set before lazy.nvim loads so plugin mappings bind correctly.
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")
