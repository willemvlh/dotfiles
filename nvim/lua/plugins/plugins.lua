return {
  { "williamboman/mason.nvim", opts = {} },
  "williamboman/mason-lspconfig.nvim",
  'neovim/nvim-lspconfig',
  'nvimtools/none-ls.nvim',
  'hrsh7th/cmp-nvim-lsp',
  'hrsh7th/cmp-buffer',
  'hrsh7th/cmp-path',
  'hrsh7th/cmp-cmdline',
  'hrsh7th/nvim-cmp',
  'hrsh7th/cmp-vsnip',
  'hrsh7th/vim-vsnip',
  { 'windwp/nvim-autopairs',   event = 'InsertEnter', opts = {} },
  { 'nvim-tree/nvim-tree.lua', lazy = false,          priority = 80 },
  "folke/tokyonight.nvim",
  "catppuccin/nvim",
  { "nvim-telescope/telescope.nvim", tag = '0.1.8', dependencies = { 'nvim-lua/plenary.nvim' } },
  "nvim-tree/nvim-web-devicons",
  "tpope/vim-endwise",
  "andymass/vim-matchup",
  "rafamadriz/friendly-snippets",
  'itchyny/lightline.vim',
  { 'akinsho/bufferline.nvim',       version = "*", dependencies = 'nvim-tree/nvim-web-devicons' },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "jay-babu/mason-nvim-dap.nvim",
      "theHamsta/nvim-dap-virtual-text"
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = 'main',
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Install parsers matching the queries this plugin ships (no-op when already installed)
      require("nvim-treesitter").install({ "markdown", "markdown_inline", "lua", "vim", "vimdoc", "query", "c", "java" })
    end,
  },
  { "github/copilot.vim" },
  { 'akinsho/toggleterm.nvim',         version = "*",     config = true },
  { "mfussenegger/nvim-jdtls", dependencies = { "mfussenegger/nvim-dap" } }
}
