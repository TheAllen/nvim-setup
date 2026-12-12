-- Treesitter powers syntax highlighting and indentation.
-- Uses the nvim-treesitter "main" branch (the old "master" branch is archived and
-- breaks on Neovim 0.11+). On "main" the plugin only installs parsers/queries;
-- highlighting is Neovim's built-in vim.treesitter.start().
-- Requires the tree-sitter CLI (brew install tree-sitter-cli) to build parsers.
local parsers = {
  "lua", "vim", "vimdoc", "query",
  "python", "javascript", "typescript", "tsx", "html", "css", "json",
  "yaml", "toml", "bash", "markdown", "markdown_inline",
  "go", "rust", "zig", "c", "cpp",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.install(parsers)

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then return end

          local function start()
            if not pcall(vim.treesitter.start, args.buf, lang) then return end
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end

          -- Replacement for the old `auto_install = true`: install missing parsers on demand.
          if not vim.treesitter.language.add(lang)
              and vim.tbl_contains(ts.get_available(), lang) then
            ts.install(lang):await(function()
              if vim.api.nvim_buf_is_valid(args.buf) then start() end
            end)
            return
          end
          start()
        end,
      })

      -- Incremental selection: the old module is gone; Neovim 0.12 has built-in
      -- `an` (parent node) / `in` (child node) in Visual mode. Keep the old keys.
      vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Select treesitter node" })
      vim.keymap.set("x", "<C-space>", "an",  { remap = true, desc = "Expand to parent node" })
      vim.keymap.set("x", "<BS>",      "in",  { remap = true, desc = "Shrink to child node" })
    end,
  },
}
