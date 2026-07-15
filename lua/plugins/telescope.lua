return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", function() require("telescope.builtin").find_files() end,           desc = "Find files" },
      { "<leader>fg", function() require("telescope.builtin").live_grep() end,            desc = "Live grep (egrep)" },
      { "<leader>fb", function() require("telescope.builtin").buffers() end,              desc = "Find buffers" },
      { "<leader>fh", function() require("telescope.builtin").help_tags() end,            desc = "Help tags" },
      { "<leader>fr", function() require("telescope.builtin").oldfiles() end,             desc = "Recent files" },
      { "<leader>fw", function() require("telescope.builtin").grep_string() end,          desc = "Grep word under cursor" },
      { "<leader>fc", function() require("telescope.builtin").commands() end,             desc = "Find commands" },
      { "<leader>fk", function() require("telescope.builtin").keymaps() end,              desc = "Find keymaps" },
      { "<leader>fs", function() require("telescope.builtin").lsp_document_symbols() end, desc = "Document symbols" },
      { "<leader>fd", function() require("telescope.builtin").diagnostics() end,          desc = "Find diagnostics" },
      { "<leader>f/", function() require("telescope.builtin").current_buffer_fuzzy_find() end, desc = "Search in buffer" },
      { "<C-p>",      function() require("telescope.builtin").find_files() end,           desc = "Find files" },
    },
    config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
      telescope.setup({
        defaults = {
          prompt_prefix = " ",
          selection_caret = " ",
          path_display = { "smart" },
          sorting_strategy = "ascending",
          layout_config = {
            prompt_position = "top",
          },
          mappings = {
            i = {
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<esc>"] = actions.close,
            },
          },
        },
        pickers = {
          find_files = { hidden = true },
        },
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
      })
      pcall(telescope.load_extension, "fzf")
    end,
  },
}
