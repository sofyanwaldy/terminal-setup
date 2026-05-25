require("neotest").setup({
  adapters = {
    require("neotest-jest")({
      jestCommand = "npx jest --",
      env = { CI = true },
    }),
    require("neotest-python")({
      runner = "pytest",
    }),
  },
  output = { open_on_run = true },
  quickfix = { enabled = false },
})

local map = function(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

map("<leader>tt", function() require("neotest").run.run() end,                       "Test nearest")
map("<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end,     "Test file")
map("<leader>ts", function() require("neotest").summary.toggle() end,                "Test summary")
map("<leader>to", function() require("neotest").output.open({ enter = true }) end,   "Test output")
map("<leader>tS", function() require("neotest").run.stop() end,                      "Stop test")
