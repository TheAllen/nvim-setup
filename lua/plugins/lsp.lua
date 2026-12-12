-- LSP: language servers via Mason, configured with the Neovim 0.11+ native API
-- (vim.lsp.config / vim.lsp.enable). Avoids the deprecated lspconfig "framework".
return {
  { "williamboman/mason.nvim", build = ":MasonUpdate", config = true },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "lua_ls",
        "pyright",
        "ts_ls",
        "rust_analyzer",
        "gopls",
        "zls",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Buffer-local keymaps applied whenever an LSP client attaches.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = function(args)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
          end
          map("n", "gd", vim.lsp.buf.definition,     "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration,    "Go to declaration")
          map("n", "gr", function() require("telescope.builtin").lsp_references() end, "References (Telescope)")
          map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
          map("n", "K",  vim.lsp.buf.hover,          "Hover docs")
          map("n", "<leader>rn", vim.lsp.buf.rename,        "Rename symbol")
          map("n", "<leader>ca", vim.lsp.buf.code_action,   "Code action")
          map("n", "<leader>d",  vim.diagnostic.open_float, "Line diagnostics")
          map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
          map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
        end,
      })

      -- Global defaults applied to every server.
      vim.lsp.config("*", { capabilities = capabilities })

      -- Per-server overrides.
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
            telemetry = { enable = false },
          },
        },
      })

      -- Activate servers (nvim-lspconfig ships their base definitions via runtimepath).
      vim.lsp.enable({
        "lua_ls",
        "pyright",
        "ts_ls",
        "rust_analyzer",
        "gopls",
        "zls",
      })

      vim.diagnostic.config({
        virtual_text = true,
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
      })
    end,
  },
}
