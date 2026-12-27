-- Project Mustafar — Neovim colorscheme (loads generated ~/.config/mustafar/colors.lua)
local theme = dofile(os.getenv("HOME") .. "/.config/mustafar/colors.lua")
local c = theme.colors

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "mustafar"

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core editor UI
hl("Normal",       { fg = c.primary, bg = c.obsidian })
hl("NormalFloat",  { fg = c.primary, bg = c.basalt })
hl("FloatBorder",  { fg = c.ash_border, bg = c.basalt })
hl("CursorLine",   { bg = c.basalt })
hl("CursorLineNr", { fg = c.sith_crimson, bold = true })
hl("LineNr",       { fg = c.muted })
hl("Visual",       { bg = c.magma_dim })
hl("Search",       { fg = c.obsidian, bg = c.bright_ember, bold = true })
hl("IncSearch",    { fg = c.primary, bg = c.sith_crimson, bold = true })
hl("WinSeparator", { fg = c.ash_border })
hl("StatusLine",   { fg = c.primary, bg = c.void })
hl("StatusLineNC", { fg = c.muted, bg = c.void })
hl("Pmenu",        { fg = c.primary, bg = c.basalt })
hl("PmenuSel",     { fg = c.primary, bg = c.slate, bold = true })

-- Syntax & Treesitter highlights
hl("Comment",      { fg = c.muted, italic = true })
hl("Constant",     { fg = c.lava_ember })
hl("String",       { fg = c.green })
hl("Number",       { fg = c.bright_ember })
hl("Boolean",      { fg = c.lava_ember, bold = true })
hl("Identifier",   { fg = c.primary })
hl("Function",     { fg = c.holo_cyan })
hl("Statement",    { fg = c.sith_crimson, bold = true })
hl("Keyword",      { fg = c.amethyst })
hl("Operator",     { fg = c.secondary })
hl("Type",         { fg = c.holo_blue })
hl("Special",      { fg = c.lava_ember })
hl("Delimiter",    { fg = c.secondary })

-- Diagnostics (LSP)
hl("DiagnosticError", { fg = c.sith_crimson })
hl("DiagnosticWarn",  { fg = c.bright_ember })
hl("DiagnosticInfo",  { fg = c.holo_cyan })
hl("DiagnosticHint",  { fg = c.holo_blue })

-- Git signs
hl("DiffAdd",    { fg = c.green })
hl("DiffChange", { fg = c.bright_ember })
hl("DiffDelete", { fg = c.sith_crimson })