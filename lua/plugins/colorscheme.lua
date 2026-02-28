return {
  --[[
  {
    "lifepillar/vim-solarized8",
    priority = 1000,
    config = function()
      vim.opt.background = "dark"
      vim.cmd.colorscheme("solarized8")
    end,
  },
  { "folke/tokyonight.nvim" },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      vim.cmd("colorscheme catppuccin-mocha")
    end,
  },
  {
  "Tsuzat/NeoSolarized.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("NeoSolarized").setup({
      style = "dark", -- or "light"
      transparent = false,
    })
    vim.cmd("colorscheme NeoSolarized")
  end,
  },
  {
  "craftzdog/solarized-osaka.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("solarized-osaka").setup({
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
      },
    })
    vim.cmd("colorscheme solarized-osaka")
  end,
  }

  {
  "tomasiser/vim-code-dark",
  lazy = false,
  priority = 1000,
  config = function()
    vim.opt.termguicolors = true
    vim.cmd("colorscheme codedark")
  end,
  }

  --]]
  {
  "NTBBloodbath/doom-one.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.doom_one_cursor_coloring = true
    vim.g.doom_one_italic_comments = true
    vim.cmd("colorscheme doom-one")
  end,
  }
}
