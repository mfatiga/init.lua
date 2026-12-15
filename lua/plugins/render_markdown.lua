return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = "markdown",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
  cmd = {
    "RenderMarkdown",
  },
  keys = {
    {
      "<leader>mt",
      "<cmd>RenderMarkdown toggle<CR>",
      desc = "Markdown preview toggle",
    },
  },
  opts = {
    -- don't auto render
    enabled = false,
  },
}
