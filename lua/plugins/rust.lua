-- Cargo.toml helper: shows latest crate versions inline, completes
-- versions/features, and offers code actions (update, open docs).
return {
  "saecki/crates.nvim",
  event = { "BufRead Cargo.toml" }, -- load only when a Cargo.toml is opened
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("crates").setup({
      completion = { cmp = { enabled = true } }, -- version/feature completion via nvim-cmp
      lsp = {
        enabled = true, -- in-process LSP for hover/code actions in Cargo.toml
        actions = true,
        completion = true,
        hover = true,
      },
    })
  end,
}
