vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  float = { border = "rounded", source = "if_many" },
  severity_sort = true,
  signs = true,
})
                                                                                               
local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if ok_cmp then
  capabilities = cmp_lsp.default_capabilities(capabilities)
end
                                                                                               
local on_attach = function(client, bufnr)
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
  end
  map("n", "gd", vim.lsp.buf.definition, "Go to Definition")
  map("n", "gD", vim.lsp.buf.declaration, "Go to Declaration")
  map("n", "gi", vim.lsp.buf.implementation, "Go to Implementation")
  map("n", "gt", vim.lsp.buf.type_definition, "Type Definition")
  map("n", "K", vim.lsp.buf.hover, "Hover Docs")
  map("n", "<C-k>", vim.lsp.buf.signature_help, "Signature Help")
  map("n", "<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
  map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code Action")
  map("n", "<leader>f", function() vim.lsp.buf.format({ async = false }) end, "Format Buffer")
  map("n", "<leader>lr", vim.lsp.buf.references, "List References") -- avoid gr conflict
  map("n", "gl", vim.diagnostic.open_float, "Line Diagnostics")
  map("n", "[d", vim.diagnostic.goto_prev, "Prev Diagnostic")
  map("n", "]d", vim.diagnostic.goto_next, "Next Diagnostic")
                                                                                               
  if client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
  end
end
                                                                                               
-- LSP servers
vim.lsp.config("lua_ls", {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
    },
  },
})
                                                                                               
-- TypeScript
vim.lsp.config("ts_ls", {
  on_attach = on_attach,
  capabilities = capabilities,
})
                                                                                               
-- Python
vim.lsp.config("pyright", {
  on_attach = on_attach,
  capabilities = capabilities,
})
                                                                                               
-- Go
vim.lsp.config("gopls", {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    gopls = {
      analyses = { unusedparams = true },
      staticcheck = true,
    },
  },
})

-- Vue 3 (Volar / @vue/language-server). Install via :MasonInstall vue-language-server
-- ts_ls handles .ts; volar handles .vue templates + scripts.
vim.lsp.config("volar", {
  on_attach = on_attach,
  capabilities = capabilities,
  filetypes = { "vue" },
})

-- ESLint LSP — install via :MasonInstall eslint-lsp
vim.lsp.config("eslint", {
  on_attach = on_attach,
  capabilities = capabilities,
})

-- finally enable all of them
vim.lsp.enable({ "lua_ls", "ts_ls", "pyright", "gopls", "volar", "eslint" })
