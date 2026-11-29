-- Follow the system light/dark theme. ~/.local/bin/theme-sync writes the mode
-- to ~/.config/theme-mode; poll it and re-check on FocusGained.
local state = vim.fn.expand("~/.config/theme-mode")
local current

local function apply()
  local f = io.open(state)
  local mode = f and f:read("*l") or "light"
  if f then f:close() end
  if mode == current then return end
  current = mode
  local name = mode == "dark" and "themes.habamax" or "themes.light"
  package.loaded[name] = nil -- re-run the theme file on every switch
  require(name)
end

apply()
local timer = vim.uv.new_timer()
timer:start(2000, 2000, vim.schedule_wrap(apply))
vim.api.nvim_create_autocmd("FocusGained", { callback = apply })
