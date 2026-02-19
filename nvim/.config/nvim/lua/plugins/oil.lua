return {
  "stevearc/oil.nvim",
  dependencies = {
    { "echasnovski/mini.icons", lazy = false },
    { "nvim-tree/nvim-web-devicons" }
  },
  config = function()
    local oil = require("oil")
    oil.setup{
      columns = {"icon"},
      keymaps = {
        ["<C-h>"] = false,
        ["<M-h>"] = "actions.select_split"
      },
      view_options = {
        show_hidden = true, 
      },
    }
  
    vim.keymap.set("n", "-", "<CMD>Oil<CR>", {desc = "Open parent directory"})
    vim.keymap.set("n", "<space>-", oil.toggle_float)
  end,
--  lazy = false
}
