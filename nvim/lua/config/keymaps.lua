local map = vim.keymap.set

map("n", "<leader>w", ":w<CR>", { desc = "Save file" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })
map("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear highlights" })
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file explorer" })

-- ================= Extra keymaps =================
map("n", "<leader>lc", ":lclose<CR>", { desc = "Close Location List" })
map("n", "<leader>qc", ":cclose<CR>", { desc = "Close Quickfix List" })

-- Tabs
map('n', '<Leader>t', ':tabnew<CR>', { noremap = true, silent = true })
map('n', '<leader>tn', ':tabnext<CR>', { noremap = true, silent = true })
map('n', '<leader>tp', ':tabprev<CR>', { noremap = true, silent = true })
map('n', '<leader>tc', ':tabclose<CR>', { noremap = true, silent = true })
map('n', '<leader>to', ':tabonly<CR>', { noremap = true, silent = true })
map('n', '<leader>tm', ':tabmove<CR>', { noremap = true, silent = true })
-- Press <leader>e to jump to the editor from the tree
map('n', '<leader>e', '<C-w>l', { noremap = true, silent = true })

-- Delete line without yanking
map('n', '<leader>D', '"_dd', { noremap = true, silent = true })

-- Visual mode: indent/outdent and keep selection
map("v", "<Tab>", ">gv")
map("v", "<S-Tab>", "<gv")

-- toggle relative numbers quickly
map("n", "<leader>un", function()
  vim.wo.relativenumber = not vim.wo.relativenumber
end, { desc = "Toggle relative number" })

-- toggle wrap
map("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "Toggle wrap" })

map("n", "<leader>ul", function()
  vim.wo.list = not vim.wo.list
end, { desc = "Toggle list" })

map("n", "<leader>um", "<cmd>RenderMarkdown toggle<cr>", { desc = "Toggle markdown render" })

