return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl",
  event = "BufReadPre",
  config = function()
    require("ibl").setup({
      indent = { char = "│" },      -- thin vertical line
      scope = { enabled = true },    -- highlight current scope
    })
  end,
}
