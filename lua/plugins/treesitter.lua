-- Treesitter powers syntax highlighting, indentation, and structural text-objects.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- new "main" branch dropped require("nvim-treesitter.configs")
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = {
          "lua", "vim", "vimdoc", "query",
          "python", "javascript", "typescript", "tsx", "html", "css", "json",
          "yaml", "toml", "bash", "markdown", "markdown_inline",
          "go", "rust", "zig", "c", "cpp",
        },
        auto_install = true,
        highlight = { enable = true, additional_vim_regex_highlighting = false },
        indent = { enable = true },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection    = "<C-space>",
            node_incremental  = "<C-space>",
            scope_incremental = false,
            node_decremental  = "<bs>",
          },
        },
      })
    end,
  },
}
