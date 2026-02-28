-- Vite: VoidZero-inspired Neovim theme (dark + light, optional dimmed)
local M = {}

local palettes = require("vite.options")
local merge = require("vite.merge")

local default_config = {
  mode = nil, -- "dark" or "light" (nil = follow vim.o.background)
  dimmed = false,
  transparent = false,
  dim_inactive = false,
  dim_snacks_bg = false,
  styles = {
    comments = { italic = true },
    keywords = { bold = false },
    functions = { bold = true },
    variables = {},
  },
  colors = {},
  highlights = {},
}

M.config = vim.deepcopy(default_config)
M.mode = "dark"
M.colors = {}

local function resolve()
  local mode = M.config.mode or (vim.o.background == "light" and "light" or "dark")
  local key = M.config.dimmed and (mode .. "_dimmed") or mode
  if not palettes[key] then key = mode end

  M.mode = mode
  M.colors = merge(palettes[key], M.config.colors)
end

function M.setup(user_opts)
  user_opts = user_opts or {}
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(default_config), user_opts)
  resolve()
end

function M.load()
  require("vite.load")(M, resolve)
end

resolve()

return M
