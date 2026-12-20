-- Colors come from the terminal (like vi), not from NvChad's base46 themes.
--
-- base46 themes are 24-bit hex palettes, and NvChad's plugin configs apply them with
-- hardcoded `dofile(vim.g.base46_cache .. "<integration>")` calls. Those calls are
-- turned into no-ops here; colors/terminal.lua sets every group with ANSI color
-- numbers instead, and 'notermguicolors' makes Neovim send those numbers to the
-- terminal, which draws them with its own palette and background.

local cache = vim.g.base46_cache
local real_dofile = dofile

function dofile(path, ...)
  if type(path) == "string" and path:sub(1, #cache) == cache then
    return {}
  end
  return real_dofile(path, ...)
end

vim.o.termguicolors = false
vim.cmd.colorscheme "terminal"
