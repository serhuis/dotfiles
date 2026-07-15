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
  
  vim.keymap.set("n", "<space>-", "<CMD>Oil<CR>", {desc = "Open parent directory"})
    vim.keymap.set("n", "<leader>-", "<cmd>oil.toggle_float()<CR>", { desc = "Toggle Oil Float", silent = true })
  end,
}
