# Cheatsheet

**Leader = `<Space>`**. In insert mode, `jk` exits to normal mode.

## Files / Buffers

| Key            | Action                          |
| -------------- | ------------------------------- |
| `<Space>w`     | Save buffer                     |
| `<Space>W`     | Save all buffers                |
| `<Space>q`     | Quit window                     |
| `<Space>Q`     | Force quit all                  |
| `<Space>bn`    | Next buffer                     |
| `<Space>bp`    | Previous buffer                 |
| `<Space>bd`    | Delete buffer                   |
| `<Space>h`     | Clear search highlight          |

## File Explorer (nvim-tree)

| Key            | Action                          |
| -------------- | ------------------------------- |
| `<Space>e`     | Toggle file explorer            |
| `<Space>o`     | Focus file explorer             |
| `<Space>fe`    | Reveal current file in tree     |

Inside the tree (default nvim-tree mappings):

| Key  | Action                |
| ---- | --------------------- |
| `a`  | Create file/folder    |
| `d`  | Delete                |
| `r`  | Rename                |
| `x`  | Cut                   |
| `c`  | Copy                  |
| `p`  | Paste                 |
| `R`  | Refresh               |
| `H`  | Toggle hidden files   |
| `?`  | Show help             |

## Telescope (fuzzy finder)

| Key            | Action                          |
| -------------- | ------------------------------- |
| `<Space>ff`    | Find files                      |
| `<Space>fg`    | Live grep (egrep)               |
| `<Space>fw`    | Grep word under cursor          |
| `<Space>fb`    | Find buffers                    |
| `<Space>fr`    | Recent files                    |
| `<Space>fh`    | Help tags                       |
| `<Space>fc`    | Find commands                   |
| `<Space>fk`    | Find keymaps                    |
| `<Space>fs`    | Document symbols (LSP)          |
| `<Space>fd`    | Diagnostics                     |
| `<Space>f/`    | Search in current buffer        |
| `<Ctrl-p>`     | Find files (alias)              |

Inside a Telescope picker:

| Key       | Action                       |
| --------- | ---------------------------- |
| `<C-j>`   | Next result                  |
| `<C-k>`   | Previous result              |
| `<CR>`    | Open selection               |
| `<C-x>`   | Open in horizontal split     |
| `<C-v>`   | Open in vertical split       |
| `<C-t>`   | Open in new tab              |
| `<Esc>`   | Close picker                 |

## Windows / Splits

| Key            | Action                          |
| -------------- | ------------------------------- |
| `<Space>sv`    | Vertical split                  |
| `<Space>sh`    | Horizontal split                |
| `<Space>sc`    | Close split                     |
| `<Ctrl-h/j/k/l>` | Move between windows          |
| `<Ctrl-Arrow>` | Resize window                   |

## LSP (active when a language server attaches)

| Key            | Action                          |
| -------------- | ------------------------------- |
| `gd`           | Go to definition                |
| `gD`           | Go to declaration               |
| `gr`           | References                      |
| `gi`           | Go to implementation            |
| `K`            | Hover docs                      |
| `<Space>rn`    | Rename symbol                   |
| `<Space>ca`    | Code action                     |
| `<Space>d`     | Show line diagnostics           |
| `[d` / `]d`    | Prev / next diagnostic          |

## Completion (nvim-cmp, insert mode)

| Key            | Action                          |
| -------------- | ------------------------------- |
| `<Tab>`        | Next item / jump in snippet     |
| `<Shift-Tab>`  | Previous item / jump back       |
| `<CR>`         | Confirm selection               |
| `<Ctrl-Space>` | Force-open completion menu      |
| `<Ctrl-e>`     | Abort completion                |
| `<Ctrl-b>` / `<Ctrl-f>` | Scroll docs            |

## Formatting

- **Format on save** is automatic (via `conform.nvim`).
- `<Space>fm` — format buffer now.
- `:ConformInfo` — see which formatters apply to the current buffer.

## Treesitter

- `<Ctrl-Space>` in normal/visual — expand selection to parent node (built-in `an`).
- `<BS>` in visual — shrink selection to child node (built-in `in`).
- `:TSUpdate` — update parsers; `:TSInstall <lang>` — add one.

## Plugin management (`lazy.nvim`)

- `:Lazy`         — UI for install/update/clean.
- `:Lazy sync`    — install missing, update existing, clean unused.
- `:Lazy update`  — update plugins.
- `:Lazy profile` — startup profiling.

## LSP / tool management (`mason.nvim`)

- `:Mason`            — UI to install/uninstall LSPs, linters, formatters.
- `:MasonInstall <pkg>` — install a tool.
- `:LspInfo`          — show attached servers for current buffer.

## Visual mode niceties

| Key            | Action                          |
| -------------- | ------------------------------- |
| `J` / `K`      | Move selection down / up        |
| `<` / `>`      | Indent left / right (keeps selection) |
| `p`            | Paste without yanking replaced text |
