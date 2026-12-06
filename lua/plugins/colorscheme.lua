-- colorscheme for neovim
return {
  -- Fix Directory and other pink-as-fox color issues
  {
    "avoonix/pink-as-fox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      -- Fix indent line colors
      -- vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#502542" })

      -- vim.api.nvim_set_hl(0, "SnacksIndentScope", { fg = "#CC8FB7" })

      -- Make NonText equal to dark purple so that things are not hidden due to the pink-as-fox background color mismatch

      -- vim.api.nvim_set_hl(0, "NonText", { fg = "#311628" })
    end,
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nordic").setup({
        on_palette = function(palette)
          palette.gray0 = "#0f1117"
        end,
        after_palette = function(_) end,
        on_highlight = function(_, _) end,
      })
    end,
  },
  {
    "tiagovla/tokyodark.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    "cocopon/iceberg.vim",
    lazy = false,
    priority = 1000,
  },
  {
    "marko-cerovac/material.nvim",
  },
  {
    "rafamadriz/neon",
  },
  {
    "Ferouk/bearded-nvim",
    name = "bearded",
    lazy = true,
    priority = 1000,
    config = function()
      require("bearded").setup({
        flavor = "arc-blueberry",
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "bearded",
    },
  },
}
