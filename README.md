# nvim-setup

A modular, batteries-included Neovim configuration built around
[`lazy.nvim`](https://github.com/folke/lazy.nvim). It aims to be a fast,
readable starting point you actually understand — every plugin lives in its own
small spec file under `lua/plugins/`, so you can add, remove, or tweak one thing
without touching the rest.

Out of the box you get the Catppuccin theme, fuzzy finding (Telescope), a file
tree (nvim-tree), Treesitter highlighting, native LSP with completion and
snippets, and format-on-save — wired together with sensible, discoverable
keymaps under the `<Space>` leader.

## Features

- **Modular structure** — entry point in `init.lua`, editor options and keymaps
  in `lua/config/`, one file per plugin in `lua/plugins/`. Plugins are lazy-loaded
  on events/keys/filetypes for a fast startup.
- **Plugin management** — [`lazy.nvim`](https://github.com/folke/lazy.nvim) with a
  committed `lazy-lock.json` for reproducible plugin versions.
- **Colorscheme** — [Catppuccin](https://github.com/catppuccin/nvim) (`frappe`
  flavour by default) with integrations for cmp, gitsigns, nvim-tree, Telescope,
  Treesitter, and native LSP.
- **Fuzzy finding** — [Telescope](https://github.com/nvim-telescope/telescope.nvim)
  with the native [`fzf`](https://github.com/nvim-telescope/telescope-fzf-native.nvim)
  sorter: files, live grep, buffers, symbols, diagnostics, keymaps, and more.
- **File explorer** — [nvim-tree](https://github.com/nvim-tree/nvim-tree.lua) with
  git status, diagnostics, indent markers, and follow-focused-file.
- **Syntax & structure** — [Treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
  highlighting, indentation, and incremental selection for a wide language set
  (Lua, Python, JS/TS/TSX, Go, Rust, Zig, C/C++, HTML/CSS, JSON/YAML/TOML, Bash,
  Markdown).
- **LSP** — [Mason](https://github.com/williamboman/mason.nvim) +
  [mason-lspconfig](https://github.com/williamboman/mason-lspconfig.nvim) using the
  **Neovim 0.11+ native** `vim.lsp.config` / `vim.lsp.enable` API (no deprecated
  lspconfig framework). Preconfigured servers: `lua_ls`, `pyright`, `ts_ls`,
  `rust_analyzer`, `gopls`, `zls`. Buffer-local LSP keymaps attach automatically.
- **Completion & snippets** — [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) with
  LSP, buffer, path, and [LuaSnip](https://github.com/L3MON4D3/LuaSnip) +
  [friendly-snippets](https://github.com/rafamadriz/friendly-snippets) sources, and
  `<Tab>`/`<S-Tab>` navigation.
- **Format on save** — [conform.nvim](https://github.com/stevearc/conform.nvim)
  with LSP fallback (stylua, ruff, prettier, gofmt, rustfmt, zigfmt, shfmt, …).
- **Auto pairs** — [nvim-autopairs](https://github.com/windwp/nvim-autopairs),
  Treesitter-aware and integrated with completion confirmation.
- **UI niceties** — [lualine](https://github.com/nvim-lualine/lualine.nvim)
  statusline, [which-key](https://github.com/folke/which-key.nvim) keybinding
  hints, and [gitsigns](https://github.com/lewis6991/gitsigns.nvim) in the gutter.
- **Markdown** — in-buffer rendering via
  [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
  (`:RenderMarkdown toggle`).

## Layout

```
nvim-setup/
├── init.lua                 # entry point; sets leader, loads modules
├── lazy-lock.json           # pinned plugin versions
├── lua/
│   ├── config/
│   │   ├── options.lua      # vim.opt settings
│   │   ├── lazy.lua         # bootstrap lazy.nvim + load plugin specs
│   │   ├── keymaps.lua      # general (non-plugin) keymaps
│   │   └── autocmds.lua     # autocommands
│   └── plugins/
│       ├── colorscheme.lua  # catppuccin
│       ├── telescope.lua    # fuzzy finder + keymaps
│       ├── nvim-tree.lua    # file explorer
│       ├── treesitter.lua   # syntax highlighting / parsing
│       ├── lsp.lua          # mason + native LSP config
│       ├── cmp.lua          # nvim-cmp + luasnip
│       ├── conform.lua      # format on save
│       ├── autopairs.lua    # bracket / quote auto-pairing
│       ├── render-markdown.lua # in-buffer markdown rendering
│       └── ui.lua           # lualine, which-key, gitsigns
└── CHEATSHEET.md            # full key binding reference
```

## Prerequisites

Install via Homebrew (most are needed by Telescope, Treesitter, and conform):

```sh
brew install neovim ripgrep fd git
# Optional but recommended: a Nerd Font for nvim-tree / lualine icons
brew install --cask font-jetbrains-mono-nerd-font
# Set your terminal to use "JetBrainsMono Nerd Font"
```

You also need a C compiler on PATH (Xcode CLT works) for Treesitter parsers and
the `fzf` sorter's `make` build:

```sh
xcode-select --install
```

## Install (symlink this folder as your Neovim config)

Clone this repo somewhere (e.g. `~/Projects/nvim-setup`). Back up any existing
config/state, then symlink it into place — adjust the source path to wherever you
cloned it:

```sh
# back up any existing config / state
mv ~/.config/nvim       ~/.config/nvim.bak.$(date +%s) 2>/dev/null || true
mv ~/.local/share/nvim  ~/.local/share/nvim.bak.$(date +%s) 2>/dev/null || true
mv ~/.local/state/nvim  ~/.local/state/nvim.bak.$(date +%s) 2>/dev/null || true
mv ~/.cache/nvim        ~/.cache/nvim.bak.$(date +%s) 2>/dev/null || true

# symlink
ln -s ~/Projects/nvim-setup ~/.config/nvim
```

## First run

```sh
nvim
```

On the first launch:
- `lazy.nvim` is cloned and installs every plugin (you'll see a UI; let it finish).
- Treesitter parsers compile (this can take ~1 min).
- Mason auto-installs the language servers listed in `lua/plugins/lsp.lua`. Watch
  progress with `:Mason`.

Install formatters Mason doesn't manage for you:

```sh
brew install stylua shfmt
pipx install ruff
npm install -g prettier
```

Restart `nvim` after the initial install finishes.

## Verifying things work

- `:checkhealth` — should be mostly green; nvim-tree may warn about Nerd Fonts if
  you skipped that.
- `:Lazy` — plugin status / update UI.
- `:Mason` — installed LSPs and tools.
- Open a file → see Catppuccin colors and syntax highlighting (Treesitter).
- `<Space>ff` opens Telescope file picker.
- `<Space>e` toggles nvim-tree.
- Save a buffer → conform formats it.
- In insert mode, start typing → completion popup appears.

## Customizing

- **Colorscheme flavor**: edit `lua/plugins/colorscheme.lua`
  (`flavour = "latte" | "frappe" | "macchiato" | "mocha"`).
- **Add a language server**: append to `ensure_installed` in the
  `mason-lspconfig` spec and to the `vim.lsp.enable({ ... })` list in
  `lua/plugins/lsp.lua`; add per-server settings with `vim.lsp.config(<name>, {...})`.
- **Add a formatter**: append to `formatters_by_ft` in `lua/plugins/conform.lua`.
- **Add a Treesitter parser**: append to `ensure_installed` in
  `lua/plugins/treesitter.lua`.
- **Add/change keymaps**: `lua/config/keymaps.lua` for global maps, or the
  `keys = { ... }` block inside each plugin spec for plugin-specific ones.

## Troubleshooting

- **Icons look like boxes**: install a Nerd Font and configure your terminal to use it.
- **Telescope live grep fails**: install `ripgrep` (`brew install ripgrep`).
- **LSP not attaching**: `:LspInfo` to see status; `:Mason` to confirm the server installed.
- **Format on save doing nothing**: `:ConformInfo` lists detected formatters for the buffer.
- **Want a clean slate**: delete `~/.local/share/nvim`, `~/.local/state/nvim`,
  `~/.cache/nvim` and relaunch.

## Outstanding / Roadmap

Known gaps and things worth improving next:

- **No install script.** Symlinking is manual (see above). A `setup.sh` that backs
  up existing config and creates the symlink would make onboarding one command.
- **Formatters aren't auto-installed.** stylua, shfmt, ruff, and prettier are
  installed by hand today. Adding
  [`mason-tool-installer`](https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim)
  would let Mason manage them alongside the LSP servers.
- **Path assumptions.** Docs assume you cloned the repo to `~/Projects/nvim-setup`;
  adjust the symlink source if you keep it elsewhere.
- **Treesitter pinned to `master`.** The config stays on the legacy branch because
  the new `main` branch drops `require("nvim-treesitter.configs")`. Migrating to the
  new setup API is pending.
- **No linting layer** beyond LSP diagnostics — consider
  [`nvim-lint`](https://github.com/mfussenegger/nvim-lint) for tools without a
  language server.
- **No debugging** — no [`nvim-dap`](https://github.com/mfussenegger/nvim-dap)
  setup yet.
- **Minimal git UI** — only gitsigns in the gutter; no
  [fugitive](https://github.com/tpope/vim-fugitive)/[neogit](https://github.com/NeogitOrg/neogit)
  for staging/committing from inside Neovim.
- **macOS-oriented.** Prerequisites are written for Homebrew; Linux/Windows users
  need to adapt the install commands.

See [`CHEATSHEET.md`](CHEATSHEET.md) for the full key binding reference.
