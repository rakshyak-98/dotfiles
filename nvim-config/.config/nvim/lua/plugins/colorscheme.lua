-- Switch theme: change the require below to themes.habamax (or another theme module)
return {
  {
    -- Built-in colorscheme loader (no external plugin)
    dir = vim.fn.stdpath("config"),
    name = "colorscheme",
    lazy = false,
    priority = 1000,
    config = function()
      require("themes.habamax")
    end,
  },
}
