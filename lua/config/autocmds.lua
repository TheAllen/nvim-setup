-- Autocommands.

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Briefly highlight yanked text
autocmd("TextYankPost", {
  group = augroup("HighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})

-- Python uses 4-space indent
autocmd("FileType", {
  group = augroup("PythonIndent", { clear = true }),
  pattern = "python",
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})

-- Exit (unlink) the active LuaSnip snippet when the cursor leaves its region,
-- so stale snippet sessions don't hijack <Tab> and jump to old placeholders.
autocmd("ModeChanged", {
  group = augroup("LuasnipUnlink", { clear = true }),
  pattern = { "s:n", "i:*" },
  callback = function()
    local ok, luasnip = pcall(require, "luasnip")
    if not ok then return end
    if luasnip.session.current_nodes[vim.api.nvim_get_current_buf()]
        and not luasnip.session.jump_active then
      luasnip.unlink_current()
    end
  end,
})

-- Trim trailing whitespace on save (excluding markdown where it can be meaningful)
autocmd("BufWritePre", {
  group = augroup("TrimWhitespace", { clear = true }),
  callback = function()
    if vim.bo.filetype == "markdown" then return end
    local save = vim.fn.winsaveview()
    vim.cmd([[keeppatterns %s/\s\+$//e]])
    vim.fn.winrestview(save)
  end,
})
