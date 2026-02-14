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
