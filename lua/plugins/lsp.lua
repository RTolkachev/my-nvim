-- LSP keymaps: set when an LSP attaches to a buffer
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)          -- go to definition
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)          -- find references
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)                -- show docs popup
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)      -- rename symbol
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts) -- code actions
    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts) -- show error details
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)        -- previous diagnostic
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)        -- next diagnostic
  end,
})

-- Go LSP
vim.lsp.config.gopls = {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gosum", "gotmpl" },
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

-- Enable both
vim.lsp.enable({ "gopls", "pyright" })

-- Format on save: Go (organize imports + format)
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    local params = vim.lsp.util.make_range_params()
    params.context = { only = { "source.organizeImports" } }
    local result = vim.lsp.buf_request_sync(0, "textDocument/codeAction", params, 1000)
    for _, res in pairs(result or {}) do
      for _, action in pairs(res.result or {}) do
        if action.edit then
          vim.lsp.util.apply_workspace_edit(action.edit, "utf-8")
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

-- No plugin needed, return empty table for lazy.nvim
return {}
