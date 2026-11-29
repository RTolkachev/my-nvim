-- LSP keymaps: set when an LSP attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)          -- go to definition
    -- nowait: don't pause for Neovim's built-in gr* maps (grn, gra, grr, ...)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, { buffer = args.buf, nowait = true }) -- find references
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)                -- show docs popup
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)      -- rename symbol
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- code actions
    vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show error details
    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts) -- previous diagnostic
    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts)  -- next diagnostic
  end,
})

-- Auto-preview: pop the diagnostic float when the cursor rests on an
-- error line (delay = updatetime, set in core/options.lua). focus=false
-- keeps the cursor in the buffer so it closes on any movement.
vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, { focus = false })
  end,
})

-- Go LSP
vim.lsp.config.gopls = {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gosum" },
  root_markers = { "go.mod", ".git" },
  settings = {
    gopls = {
      gofumpt = true,
    },
  },
}

-- Python LSP
vim.lsp.config.pyright = {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
}

-- TypeScript / JavaScript LSP (install: npm install -g typescript typescript-language-server)
vim.lsp.config.ts_ls = {
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
  root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
}

-- Zig LSP
vim.lsp.config.zls = {
  cmd = { "zls" },
  filetypes = { "zig", "zir" },
  root_markers = { "build.zig", ".git" },
}

-- SQL LSP (install: go install github.com/sqls-server/sqls@latest)
vim.lsp.config.sqls = {
  cmd = { "sqls" },
  filetypes = { "sql", "mysql" },
  root_markers = { ".sqls.yml", ".git" },
}

-- Rust LSP (install: rustup component add rust-analyzer clippy rustfmt)
vim.lsp.config.rust_analyzer = {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", "rust-project.json", ".git" },
  settings = {
    ["rust-analyzer"] = {
      cargo = { allFeatures = true },
      check = { command = "clippy" }, -- clippy lints as diagnostics on save
      inlayHints = { enable = true },
    },
  },
}

-- Enable all
vim.lsp.enable({ "gopls", "pyright", "ts_ls", "zls", "sqls", "rust_analyzer" })

-- Format on save: Go (organize imports + format)
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function(args)
    local client = vim.lsp.get_clients({ bufnr = args.buf, name = "gopls" })[1]
    if client then
      local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
      params.context = { only = { "source.organizeImports" } }
      local res = client:request_sync("textDocument/codeAction", params, 1000, args.buf)
      for _, action in pairs(res and res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
        end
      end
    end
    vim.lsp.buf.format({ async = false })
  end,
})

-- Format on save: Python
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.py",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- Format on save: TypeScript / JavaScript
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = { "*.ts", "*.tsx", "*.js", "*.jsx" },
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- Format on save: Zig
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.zig",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- Format on save: Rust (rustfmt via rust-analyzer)
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.rs",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})

-- Advertise nvim-cmp's completion capabilities to every server. Loaded at
-- startup (not lazily with nvim-cmp) so it's set before any server starts.
return {
  "hrsh7th/cmp-nvim-lsp",
  lazy = false,
  config = function()
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })
  end,
}
