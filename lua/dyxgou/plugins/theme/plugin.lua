local colors = require("dyxgou.plugins.theme.set_colors")

return {
  "tiagovla/tokyodark.nvim",

  config = function(_, opts)
    require("tokyodark").setup(opts) -- calling setup is optional
    vim.cmd([[colorscheme tokyodark]])

    colors.setup_colors()
  end,
}
