require("codeium").setup({
  enable_chat = true,
  enable_cmp_source = true,
  virtual_text = {
    enabled = true,
    key_bindings = {
      accept = "<Tab>",
      -- accept the next word
      accept_word = false,
      -- Accept the next line.
      accept_line = false,
      -- Clear the virtual text.
      clear = false,
      -- Cycle to the next completion.
      next = "<M-]>",
      -- Cycle to the previous completion.
      prev = "<M-[>",
    }
  }
})
