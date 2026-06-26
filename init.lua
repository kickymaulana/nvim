vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "autocmds"

vim.schedule(function()
  require "mappings"
end)

vim.filetype.add({
  pattern = {
    [".*%.blade%.php"] = "html", -- Paksa dibaca sebagai HTML agar semua tag langsung berwarna
  },
})

-- Autocommand agar parser PHP juga ikut aktif mendampingi HTML
vim.api.nvim_create_autocmd({ "FileType" }, {
  pattern = "html",
  callback = function()
    if vim.fn.expand("%:e") == "php" then
      vim.treesitter.start(vim.api.nvim_get_current_buf(), "php")
    end
  end,
})
