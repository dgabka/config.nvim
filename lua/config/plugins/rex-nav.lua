---@module "lazy"
---@type LazySpec
return {
  "dgabka/rex-nav.nvim",
  -- In Rex, unless Neovim runs in a tmux nested in it (tmux-nav.lua handles that).
  cond = vim.env.REX_BLOCK ~= nil and vim.env.TMUX == nil,
  opts = {
    disable_when_zoomed = true,
  },
  keys = {
    {
      "<C-h>",
      function()
        require("rex-nav").left()
      end,
      desc = "Navigate left",
    },
    {
      "<C-j>",
      function()
        require("rex-nav").down()
      end,
      desc = "Navigate down",
    },
    {
      "<C-k>",
      function()
        require("rex-nav").up()
      end,
      desc = "Navigate up",
    },
    {
      "<C-l>",
      function()
        require("rex-nav").right()
      end,
      desc = "Navigate right",
    },
  },
}
