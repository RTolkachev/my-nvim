return {
  "hrsh7th/nvim-cmp",
  event = "InsertEnter", -- load only when entering insert mode
  dependencies = {
    "hrsh7th/cmp-nvim-lsp", -- LSP completions
    "hrsh7th/cmp-buffer",   -- words from current buffer
    "hrsh7th/cmp-path",     -- file path completions
    "L3MON4D3/LuaSnip",    -- snippet engine (required by cmp)
    "saadparwaiz1/cmp_luasnip", -- snippet completions
  },
  config = function()
    local cmp = require("cmp")
    local luasnip = require("luasnip")

    cmp.setup({
      snippet = {
        expand = function(args)
          luasnip.lsp_expand(args.body)
        end,
      },
      mapping = cmp.mapping.preset.insert({
        ["<C-j>"] = cmp.mapping.select_next_item(), -- next suggestion
        ["<C-k>"] = cmp.mapping.select_prev_item(), -- previous suggestion
        ["<C-Space>"] = cmp.mapping.complete(),      -- trigger completion manually
        ["<C-e>"] = cmp.mapping.abort(),             -- close menu
        ["<CR>"] = cmp.mapping.confirm({ select = true }), -- accept selected
        ["<Tab>"] = cmp.mapping(function(fallback)   -- tab to jump in snippets
          if luasnip.expand_or_jumpable() then
            luasnip.expand_or_jump()
          else
            fallback()
          end
        end, { "i", "s" }),
      }),
      sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- LSP suggestions first
        { name = "luasnip" },  -- snippets
        { name = "path" },     -- file paths
      }, {
        { name = "buffer" },   -- buffer words as fallback
      }),
    })

    -- Tell LSP servers about cmp's extended capabilities
    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })
  end,
}
