-- Set leader key early
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- Load core configs
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Bootstrap lazy.nvim
require("utils.lazy")

-- Load plugins
require("plugins")

