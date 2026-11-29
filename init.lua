require("core.options")
require("core.spell")

-- Bootstrap lazy.nvim (auto-installs on first run)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Auto-load all plugin specs from lua/plugins/*.lua
require("lazy").setup("plugins", {
  rocks = { enabled = false }, -- no plugin here needs luarocks
})
