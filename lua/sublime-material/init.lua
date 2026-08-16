local M = {}

--- Default configuration
M.config = {
  style = "dark", -- "dark" | "light"
  transparent = false,
  term_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
}

--- Setup theme configuration
---@param opts table|nil User options
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

--- Apply terminal color variables for Neovim's built-in terminal
---@param colors table
local function set_terminal_colors(colors)
  vim.g.terminal_color_0 = colors.bg
  vim.g.terminal_color_1 = colors.red
  vim.g.terminal_color_2 = colors.green
  vim.g.terminal_color_3 = colors.yellow
  vim.g.terminal_color_4 = colors.blue
  vim.g.terminal_color_5 = colors.purple
  vim.g.terminal_color_6 = colors.cyan
  vim.g.terminal_color_7 = colors.fg
  vim.g.terminal_color_8 = colors.comment
  vim.g.terminal_color_9 = colors.error_red
  vim.g.terminal_color_10 = colors.green
  vim.g.terminal_color_11 = colors.yellow
  vim.g.terminal_color_12 = colors.blue
  vim.g.terminal_color_13 = colors.purple
  vim.g.terminal_color_14 = colors.cyan
  vim.g.terminal_color_15 = "#FFFFFF"
end

--- Load colorscheme
---@param variant string|nil "dark" | "light"
function M.load(variant)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  variant = variant or M.config.style or (vim.o.background == "light" and "light" or "dark")
  vim.o.background = variant
  vim.g.colors_name = "sublime-material" .. (variant == "light" and "-light" or "")

  local colors = require("sublime-material.colors").get(variant, M.config)
  if M.config.on_colors then
    M.config.on_colors(colors)
  end

  local highlights = require("sublime-material.highlights").get(colors, M.config)
  if M.config.on_highlights then
    M.config.on_highlights(highlights, colors)
  end

  for group, hl_opts in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, hl_opts)
  end

  if M.config.term_colors then
    set_terminal_colors(colors)
  end
end

return M
