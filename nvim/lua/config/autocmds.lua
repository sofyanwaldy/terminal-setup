-- Optional: relative only in Normal mode, absolute in Insert mode
vim.api.nvim_create_autocmd("InsertEnter", {
  callback = function() vim.opt.relativenumber = false end,
})
vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function() vim.opt.relativenumber = true end,
})
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local args = vim.fn.argv()
    if #args == 1 then
      local stat = vim.loop.fs_stat(args[1])
      if stat and stat.type == "directory" then
        require("nvim-tree.api").tree.open()
      end
    end
  end,
})

