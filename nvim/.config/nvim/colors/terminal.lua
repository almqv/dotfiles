-- terminal: colors inherited from the terminal, like vi.
--
-- Only ANSI color numbers (0-15) and NONE are used, never hex, so the terminal's
-- own palette, background, opacity and blur are what you see. Syntax follows
-- Vim's classic dark scheme; editor chrome (numbers, bars, borders) stays quiet.
-- Needs 'notermguicolors' (set in lua/termcolors.lua).

vim.cmd "highlight clear"
vim.g.colors_name = "terminal"

local attrs = { "bold", "italic", "underline", "undercurl", "reverse", "strikethrough" }

local function hi(name, o)
  local cterm = {}
  for _, a in ipairs(attrs) do
    cterm[a] = o[a]
  end
  vim.api.nvim_set_hl(0, name, { ctermfg = o.fg, ctermbg = o.bg, cterm = cterm })
end

local function link(name, target)
  vim.api.nvim_set_hl(0, name, { link = target })
end

local groups = {
  -- syntax (Vim classic)
  Comment = { fg = 4 },
  Constant = { fg = 13 },
  Identifier = { fg = 6 },
  Statement = { fg = 3 },
  PreProc = { fg = 12 },
  Type = { fg = 2 },
  Special = { fg = 9 },
  Underlined = { fg = 12, underline = true },
  Ignore = { fg = 0 },
  Error = { fg = 15, bg = 1 },
  Todo = { fg = 0, bg = 3 },
  Operator = {},
  Delimiter = {},
  Added = { fg = 2 },
  Changed = { fg = 3 },
  Removed = { fg = 1 },

  -- treesitter / LSP: variables and punctuation stay plain text, as in vi
  ["@variable"] = {},
  ["@variable.parameter"] = {},
  ["@variable.member"] = {},
  ["@property"] = {},
  ["@module"] = {},
  ["@punctuation"] = {},

  -- editor
  Normal = {},
  NormalFloat = {},
  FloatBorder = { fg = 8 },
  FloatTitle = { bold = true },
  LineNr = { fg = 8 },
  CursorLineNr = { bold = true },
  CursorLine = {},
  CursorColumn = {},
  ColorColumn = { bg = 0 },
  SignColumn = {},
  FoldColumn = { fg = 8 },
  Folded = { fg = 8 },
  NonText = { fg = 8 },
  EndOfBuffer = { fg = 8 },
  SpecialKey = { fg = 8 },
  Whitespace = { fg = 0 },
  Visual = { reverse = true },
  VisualNOS = { reverse = true },
  Search = { fg = 0, bg = 3 },
  CurSearch = { fg = 0, bg = 11 },
  IncSearch = { reverse = true },
  MatchParen = { bold = true, underline = true },
  WinSeparator = { fg = 8 },
  Title = { fg = 13, bold = true },
  Directory = { fg = 4 },
  ErrorMsg = { fg = 1 },
  WarningMsg = { fg = 3 },
  ModeMsg = { bold = true },
  MoreMsg = { fg = 2 },
  Question = { fg = 2 },
  QuickFixLine = { bold = true },
  WildMenu = { reverse = true },
  Pmenu = {},
  PmenuSel = { reverse = true },
  PmenuSbar = {},
  PmenuThumb = { bg = 8 },
  StatusLine = { fg = 7 },
  StatusLineNC = { fg = 8 },
  TabLine = { fg = 8 },
  TabLineSel = { bold = true },
  TabLineFill = {},
  DiffAdd = { fg = 2 },
  DiffChange = { fg = 3 },
  DiffDelete = { fg = 1 },
  DiffText = { fg = 3, bold = true },
  SpellBad = { undercurl = true },
  SpellCap = { undercurl = true },
  SpellLocal = { undercurl = true },
  SpellRare = { undercurl = true },
  LspReferenceText = { underline = true },
  LspReferenceRead = { underline = true },
  LspReferenceWrite = { underline = true },

  -- diagnostics
  DiagnosticError = { fg = 1 },
  DiagnosticWarn = { fg = 3 },
  DiagnosticInfo = { fg = 4 },
  DiagnosticHint = { fg = 6 },
  DiagnosticOk = { fg = 2 },
  DiagnosticUnderlineError = { undercurl = true },
  DiagnosticUnderlineWarn = { undercurl = true },
  DiagnosticUnderlineInfo = { undercurl = true },
  DiagnosticUnderlineHint = { undercurl = true },

  -- NvChad statusline (vscode style)
  StText = { fg = 7 },
  St_Mode = { bold = true },
  St_lspError = { fg = 1 },
  St_lspWarning = { fg = 3 },
  St_lspHints = { fg = 5 },
  St_lspInfo = { fg = 2 },

  -- NvChad tabufline (its "Tabline" group is the same as TabLine: names ignore case)
  TbFill = {},
  TbBufOn = { bold = true },
  TbBufOff = { fg = 8 },
  TbBufOnModified = { fg = 2 },
  TbBufOffModified = { fg = 1 },
  TbBufOnClose = { fg = 1 },
  TbBufOffClose = { fg = 8 },
  TbTabOn = { bold = true },
  TbTabOff = { fg = 8 },
  TbTabNewBtn = { fg = 7 },
  TbTabCloseBtn = { fg = 1 },
  TBTabTitle = { reverse = true },
  TbThemeToggleBtn = { fg = 7 },
  TbCloseAllBufsBtn = { fg = 1 },

  -- NvChad completion menu
  CmpPmenu = {},
  CmpSel = { reverse = true },
  CmpBorder = { fg = 8 },
  CmpDoc = {},
  CmpDocBorder = { fg = 8 },

  TelescopeBorder = { fg = 8 },

  -- indent guides (NvChad's indent-blankline setup refuses to start without these)
  IblChar = { fg = 0 },
  IblScopeChar = { fg = 8 },
}

for name, o in pairs(groups) do
  hi(name, o)
end

-- Vim's classic sub-groups follow their parent group
local parents = {
  Constant = { "String", "Character", "Number", "Boolean", "Float" },
  Identifier = { "Function" },
  Statement = { "Conditional", "Repeat", "Label", "Keyword", "Exception" },
  PreProc = { "Include", "Define", "Macro", "PreCondit" },
  Type = { "StorageClass", "Structure", "Typedef" },
  Special = { "SpecialChar", "Tag", "SpecialComment", "Debug" },
  WinSeparator = { "VertSplit" },
  Search = { "Substitute" },
}

for parent, children in pairs(parents) do
  for _, child in ipairs(children) do
    link(child, parent)
  end
end
