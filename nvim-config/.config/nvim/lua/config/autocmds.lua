-- Autocommands
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- Highlight yanked text
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- Restore cursor position
autocmd("BufReadPost", {
  group = augroup("restore_cursor", { clear = true }),
  callback = function(event)
    local exclude = { "gitcommit", "gitrebase", "xxd", "commit" }
    local buf = event.buf
    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].last_loc then
      return
    end
    vim.b[buf].last_loc = true
    local mark = vim.api.nvim_buf_get_mark(buf, '"')
    local lcount = vim.api.nvim_buf_line_count(buf)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Remove trailing whitespace on save (skip markdown/diff)
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  callback = function()
    local ft = vim.bo.filetype
    if ft == "markdown" or ft == "diff" or ft == "mail" then
      return
    end
    local view = vim.fn.winsaveview()
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.winrestview(view)
  end,
})

-- Close some filetypes with q
autocmd("FileType", {
  group = augroup("close_with_q", { clear = true }),
  pattern = {
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "checkhealth",
    "startuptime",
    "tsplayground",
    "PlenaryTestPopup",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
  end,
})

-- Language-specific indentation
autocmd("FileType", {
  group = augroup("filetype_indent", { clear = true }),
  pattern = { "python", "go", "rust", "c", "cpp" },
  callback = function()
    vim.opt_local.shiftwidth = 4
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
  end,
})

autocmd("FileType", {
  group = augroup("go_tabs", { clear = true }),
  pattern = "go",
  callback = function()
    vim.opt_local.expandtab = false
  end,
})

-- Resize splits when terminal is resized
autocmd("VimResized", {
  group = augroup("resize_splits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

-- Single bottom line: hide the tmux status bar while nvim has the pane, so
-- lualine is the only status line. tmux hooks restore it elsewhere.
if vim.env.TMUX then
  local function tmux_status(state)
    vim.fn.jobstart({ "tmux", "set", "-g", "status", state }, { detach = true })
  end

  local group = augroup("tmux_status_bar", { clear = true })

  autocmd({ "VimEnter", "VimResume" }, {
    group = group,
    callback = function()
      tmux_status("off")
    end,
  })

  autocmd({ "VimLeave", "VimSuspend" }, {
    group = group,
    callback = function()
      -- synchronous: the event loop is gone by the time VimLeave returns
      vim.fn.system({ "tmux", "set", "-g", "status", "on" })
    end,
  })
end
