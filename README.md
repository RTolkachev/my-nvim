# my-nvim

## System Dependencies

Install before first launch:

macOS (Homebrew):

```bash
brew install neovim tree-sitter-cli ripgrep fd node
npm install -g pyright typescript typescript-language-server
go install golang.org/x/tools/gopls@latest
go install github.com/sqls-server/sqls@latest
rustup component add rust-analyzer clippy rustfmt
```

Linux:

```bash
# Neovim 0.11+ (from GitHub release, not apt)
sudo tar -xzf nvim-linux-x86_64.tar.gz -C /opt
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim

# Tree-sitter CLI (compiles syntax parsers)
sudo apt install tree-sitter-cli

# Ripgrep (telescope live grep)
sudo apt install ripgrep

# fd (telescope file finder - Ubuntu installs as fdfind)
sudo apt install fd-find
sudo ln -sf /usr/bin/fdfind /usr/local/bin/fd

# npm (needed for pyright)
sudo apt install npm

# Go LSP
go install golang.org/x/tools/gopls@latest

# Go imports formatter
go install golang.org/x/tools/cmd/goimports@latest

# Python LSP
sudo npm install -g pyright

# Rust LSP + linter + formatter (rustup proxies exist, but the components must be installed)
rustup component add rust-analyzer clippy rustfmt
```

## First Launch

1. Open `nvim` — lazy.nvim bootstraps automatically
2. `:Lazy sync` — installs all plugins
3. Treesitter parsers install automatically (list in `lua/plugins/treesitter.lua`)

To update everything later: `:Lazy sync` (plugins, writes `lazy-lock.json`)
then `:TSUpdate` (parsers).

## Keymaps

Leader key is `Space`. `jk` exits to Normal mode from any mode.

### File Navigation (telescope)

| Keymap | Action |
|--------|--------|
| `Space ff` | Find files |
| `Space fg` | Grep text across files |
| `Space fb` | Switch buffers |
| `Space fh` | Search help docs |
| `Space fr` | Recent files |
| `Space e` | Toggle file explorer (neo-tree) |

### LSP (active in Go/Python/TS/Zig/Rust files)

| Keymap | Action |
|--------|--------|
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover docs |
| `Space rn` | Rename symbol |
| `Space ca` | Code actions |
| `Space d` | Show diagnostic details |
| `[d` / `]d` | Prev/next diagnostic |

### Completion (insert mode)

| Keymap | Action |
|--------|--------|
| `Ctrl+j/k` | Navigate suggestions |
| `Enter` | Accept suggestion |
| `Ctrl+Space` | Trigger completion |
| `Ctrl+e` | Dismiss menu |
| `Tab` | Expand/jump in snippet |

### Rust (crates.nvim, active in Cargo.toml)

Latest crate versions are shown inline next to each dependency. `K` hovers
crate info, `Space ca` offers actions (update version, open docs/repo), and
completion suggests versions and features. Clippy runs on save; rustfmt
formats on save.

### Spell check

Built-in Vim spell checker (English, `en_us`). On automatically for markdown,
text and gitcommit buffers, and for comments/strings in code files
(identifiers and fenced code blocks are skipped). `camelCase` words are
checked part by part.

| Keymap | Action |
|--------|--------|
| `]s` / `[s` | Next/prev misspelled word |
| `z=` | Pick a suggestion (telescope) |
| `zg` | Add word to dictionary |
| `zw` | Mark word as wrong |
| `zug` / `zuw` | Undo `zg` / `zw` |
| `Space ts` | Toggle spell check in this buffer |

Words added with `zg` go to `spell/en.utf-8.add`, which is tracked in git; the
compiled `.spl` file is gitignored and rebuilt on startup.

### Git (gitsigns)

| Keymap | Action |
|--------|--------|
| `]h` / `[h` | Next/prev hunk |
| `Space hp` | Preview hunk |
| `Space hs` | Stage hunk |
| `Space hu` | Unstage hunk |
| `Space hb` | Blame line |

### Editing

| Keymap | Action |
|--------|--------|
| `gcc` | Toggle comment (line) |
| `gc` | Toggle comment (visual selection) |

### General

| Keymap | Action |
|--------|--------|
| `Space` (pause) | Show all keymaps (which-key) |
