require("conform").setup({
  formatters_by_ft = {
    javascript     = { "prettierd", "prettier", stop_after_first = true },
    typescript     = { "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "prettierd", "prettier", stop_after_first = true },
    vue            = { "prettierd", "prettier", stop_after_first = true },
    json           = { "prettierd", "prettier", stop_after_first = true },
    jsonc          = { "prettierd", "prettier", stop_after_first = true },
    yaml           = { "prettierd", "prettier", stop_after_first = true },
    markdown       = { "prettierd", "prettier", stop_after_first = true },
    html           = { "prettierd", "prettier", stop_after_first = true },
    css            = { "prettierd", "prettier", stop_after_first = true },
    scss           = { "prettierd", "prettier", stop_after_first = true },
    python         = { "ruff_format", "black", stop_after_first = true },
    lua            = { "stylua" },
    sh             = { "shfmt" },
    bash           = { "shfmt" },
    go             = { "gofmt" },
  },
  format_on_save = { timeout_ms = 500, lsp_fallback = true },
})

vim.keymap.set({ "n", "v" }, "<leader>f", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format buffer (conform)" })
