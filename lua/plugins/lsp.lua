return {
  {
    'mason-org/mason-lspconfig.nvim',
    lazy = false,
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'neovim/nvim-lspconfig',
      -- Blink registers capabilities through vim.lsp.config('*', ...).
      'saghen/blink.cmp',
    },
    opts = {
      ensure_installed = LeetVim.language_servers,
      -- Keep the retired Next LS disabled if it is still installed in Mason.
      automatic_enable = { exclude = { 'nextls' } },
    }
  },

  -- nvim dev
  {
    "folke/lazydev.nvim",
    ft = "lua", -- only load on lua files
    opts = {
      library = {
        -- See the configuration section for more details
        -- Load luvit types when the `vim.uv` word is found
        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
      },
    },
  },
}
