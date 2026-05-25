require("nvim-tree").setup({
  sort = { sorter = "case_sensitive" },
  renderer = {
    group_empty = true,
  },
  view = { adaptive_size = true, width = 30 },
  update_focused_file = { enable = true, update_root = true },
  filters = { dotfiles = false, git_ignored = false },
  git = { ignore = false },
  on_attach = function(bufnr)
    local api = require("nvim-tree.api")
    api.config.mappings.default_on_attach(bufnr)
    local function opts(desc)
      return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
    end
    vim.keymap.set("n", "u", api.tree.change_root_to_parent, opts("Up"))
  end,
})
-- Resize helpers
vim.keymap.set("n", "<leader>+", ":vertical resize +5<CR>")
vim.keymap.set("n", "<leader>-", ":vertical resize -5<CR>")

