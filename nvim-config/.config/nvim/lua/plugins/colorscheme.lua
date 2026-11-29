-- Theme: follows the system light/dark setting (lua/themes/auto.lua).
return {
  {
    -- Built-in colorscheme loader (no external plugin)
    dir = vim.fn.stdpath("config"),
    name = "colorscheme",
    lazy = false,
    priority = 1000,
    config = function()
      require("themes.auto")
    end,
  },
}
