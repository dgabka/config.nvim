---@module "lazy"
---@type LazySpec
return {
  "alexghergh/nvim-tmux-navigation",
  -- Outside Rex, or in a tmux nested in it (rex-nav.lua handles plain Rex).
  cond = vim.env.REX_BLOCK == nil or vim.env.TMUX ~= nil,
  opts = {
    disable_when_zoomed = true,
  },
  keys = {
    {
      "<C-h>",
      function()
        require("nvim-tmux-navigation").NvimTmuxNavigateLeft()
      end,
      desc = "Navigate left",
    },
    {
      "<C-j>",
      function()
        require("nvim-tmux-navigation").NvimTmuxNavigateDown()
      end,
      desc = "Navigate down",
    },
    {
      "<C-k>",
      function()
        require("nvim-tmux-navigation").NvimTmuxNavigateUp()
      end,
      desc = "Navigate up",
    },
    {
      "<C-l>",
      function()
        require("nvim-tmux-navigation").NvimTmuxNavigateRight()
      end,
      desc = "Navigate right",
    },
  },
}
