return {
  {
    "doki-theme/doki-theme-vim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd("syntax enable")
      vim.cmd("colorscheme hatsune_miku")
    end,
  },
}
