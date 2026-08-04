return {
  {
    "Mofiqul/vscode.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "light",
      transparent = false,
      italic_comments = true,
    },
    config = function(_, opts)
      vim.o.background = "light"
      require("vscode").setup(opts)
      vim.cmd.colorscheme("vscode")
    end,
  },
}
