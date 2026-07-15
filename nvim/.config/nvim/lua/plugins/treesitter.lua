return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter.config").setup{
        -- your options here
        auto_install = false,
        ensure_installed = "all",
        highlight = { enable = true },
        indent = { enable = true },
      }

    require('nvim-treesitter').install{
      "c",
      "bash",
      "lua",
    }
    end
  }
}









