return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- load after startup
  config = function()
    require("which-key").setup()
  end,
}
