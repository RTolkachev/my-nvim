return {
  {
    "lifepillar/vim-solarized8",
    priority = 1000,
    config = function()
      vim.opt.background = "dark"
      vim.cmd.colorscheme("solarized8")
    end,
  },
  { "folke/tokyonight.nvim" },
}
