require("lazy").setup({
  -- UI
  { "folke/tokyonight.nvim", lazy = false, priority = 1000, config = function() vim.cmd.colorscheme("tokyonight-night") end },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, config = true },
  {
    "nvim-tree/nvim-tree.lua",
    keys = {
      {
        "<C-n>", "<cmd>NvimTreeToggle<cr>",
        mode = { "n", "t" }, desc = "Toggle NvimTree"
      }
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function() require("plugins.nvimtree") end
  },

  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- LSP
  { "neovim/nvim-lspconfig", config = function() require("plugins.lsp") end },
  { "williamboman/mason.nvim", build = ":MasonUpdate", config = true },
  { "williamboman/mason-lspconfig.nvim", config = true },

  -- Completion
  { "hrsh7th/nvim-cmp", dependencies = { "hrsh7th/cmp-nvim-lsp", "L3MON4D3/LuaSnip" }, config = function() require("plugins.completion") end },
  { "Exafunction/windsurf.nvim", dependencies = { "nvim-lua/plenary.nvim", "hrsh7th/nvim-cmp"}, config = function() require("plugins.windsurf") end },

  -- Treesitter
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate", config = function() require("plugins.treesitter") end },

  -- Auto-close JSX/HTML/Vue tags (treesitter-based)
  { "windwp/nvim-ts-autotag", event = "InsertEnter", opts = {} },

  -- Formatting (prettier / black / stylua / shfmt)
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    config = function() require("plugins.conform") end,
  },

  -- Test runner (jest / pytest)
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-neotest/neotest-jest",
      "nvim-neotest/neotest-python",
    },
    cmd = { "Neotest" },
    keys = { "<leader>tt", "<leader>tf", "<leader>ts", "<leader>to", "<leader>tS" },
    config = function() require("plugins.neotest") end,
  },

  -- Telescope
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim", { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' } }, config = function() require("plugins.telescope") end },

  -- Indent guides (ibl)
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("ibl").setup({
        indent = { char = "▏" },
        scope = { show_start = false, show_end = false },
      })
    end,
  },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = { { "<C-t>", "<cmd>ToggleTerm<cr>", mode = { "n", "t" }, desc = "Toggle Terminal" } },
    config = function() require("plugins.toggleterm") end,
  },

  -- Flash
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  },

  -- Markdown renderer
  require("plugins.render-markdown"),

  -- Git
  {
    "lewis6991/gitsigns.nvim",
    event = "BufRead",
    config = function() require("plugins.gitsigns") end,
  },

  {
    'numToStr/Comment.nvim',
    opts = {
        -- add any options here
    }
  },
})

