# my-nvim

## System Dependencies

Install before first launch:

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
```

## First Launch

1. Open `nvim` — lazy.nvim bootstraps automatically
2. `:Lazy sync` — installs all plugins
3. `:TSInstall lua go gomod gosum python` — installs treesitter parsers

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
| `Space o` | Open file explorer (oil) |

### LSP (active in Go/Python files)

| Keymap | Action |
|--------|--------|
| `gd` | Go to definition |
| `gr` | Find references |
| `K` | Hover docs |
| `Space rn` | Rename symbol |
| `Space ca` | Code actions |
| `Space e` | Show diagnostic details |
| `[d` / `]d` | Prev/next diagnostic |

### Completion (insert mode)

| Keymap | Action |
|--------|--------|
| `Ctrl+j/k` | Navigate suggestions |
| `Enter` | Accept suggestion |
| `Ctrl+Space` | Trigger completion |
| `Ctrl+e` | Dismiss menu |
| `Tab` | Expand/jump in snippet |

### Git (gitsigns)

| Keymap | Action |
|--------|--------|
| `]h` / `[h` | Next/prev hunk |
| `Space hp` | Preview hunk |
| `Space hs` | Stage hunk |
| `Space hu` | Undo stage hunk |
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
