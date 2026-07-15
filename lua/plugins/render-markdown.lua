-- In-buffer rendering for markdown files (headings, code blocks, tables, etc.).
-- Use :RenderMarkdown toggle to flip rendering on/off.
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },
}
