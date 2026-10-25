-- Theme: dark habamax. Switch by requiring another module in lua/themes
-- (e.g. themes.light for VS Code Light Modern).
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
