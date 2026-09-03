return {
  "catppuccin/nvim",
  lazy = false,
  name = "catppuccin",
  priority = 1000,

  config = function()
    require("catppuccin").setup({
      flavour = "mocha",
      transparent_background = true,
      integrations = {
        telescope = {
          enabled = true,
          style = default,
        },
        lualine = true,
      },
    })
    vim.cmd.colorscheme("catppuccin")
  end,
}
