vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>")
vim.keymap.set("n", "<leader>en", function() 
  require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
end)
require("telescope").setup({
  defaults = {
    layout_config = { width = 0.9, height = 0.85 },
    mappings = { i = { ["<C-q>"] = require("telescope.actions").close } },
  },
})

