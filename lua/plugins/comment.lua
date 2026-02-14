return {
  "numToStr/Comment.nvim",
  event = "BufReadPre",
  config = function()
    require("Comment").setup()
    -- gcc = toggle comment on current line
    -- gc  = toggle comment on selection (visual mode)
  end,
}
