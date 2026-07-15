return {
  {
    "nvim-tree/nvim-tree.lua",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>",   desc = "Toggle file explorer" },
      { "<leader>o", "<cmd>NvimTreeFocus<CR>",    desc = "Focus file explorer" },
      { "<leader>fe", "<cmd>NvimTreeFindFile<CR>", desc = "Reveal current file in tree" },
    },
    config = function()
      require("nvim-tree").setup({
        view = { width = 32, side = "left" },
        renderer = {
          group_empty = true,
          indent_markers = { enable = true },
          icons = { show = { folder_arrow = true } },
        },
        filters = { dotfiles = false },
        git = { enable = true, ignore = false },
        diagnostics = { enable = true },
        update_focused_file = { enable = true },
        actions = { open_file = { quit_on_open = false } },
      })
    end,
  },
}
