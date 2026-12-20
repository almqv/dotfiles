-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

-- Colors are inherited from the terminal (colors/terminal.lua, lua/termcolors.lua);
-- base46 themes below are not applied, so the theme picker has no effect.
M.base46 = {
  theme = "gruvchad",
  theme_toggle = { "gruvchad", "everforest_light" },

  -- hl_override = {
  --   Comment = { italic = true },
  --   ["@comment"] = { italic = true },
  -- },
}

-- M.nvdash = { load_on_startup = true }

M.ui = {
  -- plain text statusline, like vi's ruler
  statusline = { theme = "vscode" },
  -- tabufline = {
  --   lazyload = false
  -- }
}

return M
