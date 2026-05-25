require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "lua", "vim", "vimdoc",
    "typescript", "javascript", "tsx",
    "vue", "html", "css", "json", "json5",
    "python",
    "yaml", "toml",
    "markdown", "markdown_inline",
    "bash", "dockerfile", "gitignore", "gitcommit",
    "go",
  },
  highlight = { enable = true },
  indent = { enable = true },
  autotag = { enable = true },
})

