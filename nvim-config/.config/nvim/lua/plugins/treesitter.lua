return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
    },
    config = function()
      local ensure = {
        "bash",
        "c",
        "cpp",
        "css",
        "dockerfile",
        "go",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "regex",
        "rust",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      }

      require("nvim-treesitter").setup({
        install_dir = vim.fn.stdpath("data") .. "/site",
      })

      -- Install missing parsers asynchronously (no-op if already present)
      require("nvim-treesitter").install(ensure)

      -- Enable highlighting + indent for buffers with an installed parser
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterSetup", { clear = true }),
        callback = function(args)
          local ok, lang = pcall(vim.treesitter.language.get_lang, args.match)
          if not ok or not lang then
            return
          end
          if not vim.treesitter.language.add(lang) then
            return
          end
          vim.treesitter.start(args.buf)
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      -- Textobjects (main-branch API)
      require("nvim-treesitter-textobjects").setup({
        select = {
          lookahead = true,
        },
        move = {
          set_jumps = true,
        },
      })

      local select = require("nvim-treesitter-textobjects.select")
      local move = require("nvim-treesitter-textobjects.move")

      local select_maps = {
        ["af"] = "@function.outer",
        ["if"] = "@function.inner",
        ["ac"] = "@class.outer",
        ["ic"] = "@class.inner",
        ["aa"] = "@parameter.outer",
        ["ia"] = "@parameter.inner",
      }
      for key, query in pairs(select_maps) do
        vim.keymap.set({ "x", "o" }, key, function()
          select.select_textobject(query, "textobjects")
        end)
      end

      local move_maps = {
        ["]f"] = { move.goto_next_start, "@function.outer" },
        ["]c"] = { move.goto_next_start, "@class.outer" },
        ["[f"] = { move.goto_previous_start, "@function.outer" },
        ["[c"] = { move.goto_previous_start, "@class.outer" },
      }
      for key, spec in pairs(move_maps) do
        local fn, query = spec[1], spec[2]
        vim.keymap.set({ "n", "x", "o" }, key, function()
          fn(query, "textobjects")
        end)
      end
    end,
  },
}
