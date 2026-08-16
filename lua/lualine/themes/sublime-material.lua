local variant = vim.o.background == "light" and "light" or "dark"
local colors = require("sublime-material.colors").get(variant)

local theme = {}

theme.normal = {
  a = { bg = colors.blue, fg = colors.bg, bold = true },
  b = { bg = colors.bg_highlight, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

theme.insert = {
  a = { bg = colors.green, fg = colors.bg, bold = true },
  b = { bg = colors.bg_highlight, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

theme.visual = {
  a = { bg = colors.purple, fg = colors.bg, bold = true },
  b = { bg = colors.bg_highlight, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

theme.replace = {
  a = { bg = colors.red, fg = colors.bg, bold = true },
  b = { bg = colors.bg_highlight, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

theme.command = {
  a = { bg = colors.yellow, fg = colors.bg, bold = true },
  b = { bg = colors.bg_highlight, fg = colors.fg },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

theme.inactive = {
  a = { bg = colors.bg_dark, fg = colors.comment, bold = true },
  b = { bg = colors.bg_dark, fg = colors.comment },
  c = { bg = colors.bg_dark, fg = colors.comment },
}

return theme
