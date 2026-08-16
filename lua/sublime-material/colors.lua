local M = {}

--- Generate palette based on variant ("dark" or "light") and configuration
---@param variant string "dark" | "light"
---@param config table
---@return table
function M.get(variant, config)
  variant = variant or "dark"
  config = config or {}

  if variant == "dark" then
    local colors = {
      bg = "#252526",
      bg_dark = "#1E1E1E",
      bg_popup = "#263238",
      bg_sidebar = "#1E1E1E",
      bg_highlight = "#2E2E30",
      bg_search = "#F8E71C",
      bg_visual = "#2B4045",

      fg = "#EEFFFF",
      fg_dark = "#B2CCD6",
      fg_gutter = "#37474F",
      fg_sidebar = "#EEFFFF",

      comment = "#546E7A",
      guide = "#37474F",
      active_guide = "#80CBC4",
      invisibles = "#65737E",

      caret = "#FFCC00",
      cursor = "#FFCC00",

      red = "#F07178",
      error_red = "#FF5370",
      orange = "#F78C6C",
      yellow = "#FFCB6B",
      green = "#C3E88D",
      cyan = "#89DDFF",
      blue = "#82AAFF",
      purple = "#C792EA",
      teal = "#80CBC4",
      steel = "#B2CCD6",
      brown = "#C17E70",

      git = {
        add = "#C3E88D",
        change = "#FFCB6B",
        delete = "#FF5370",
        ignored = "#65737E",
      },

      diff = {
        add = "#1B3B2B",
        change = "#2A3C4D",
        delete = "#4A2026",
        text = "#3D5A73",
      },
    }

    if config.transparent then
      colors.bg = "NONE"
      colors.bg_dark = "NONE"
    end

    return colors
  else
    local colors = {
      bg = "#F3F3F3",
      bg_dark = "#E7EAEC",
      bg_popup = "#FAFAFA",
      bg_sidebar = "#E7EAEC",
      bg_highlight = "#E5E8EA",
      bg_search = "#F8E71C",
      bg_visual = "#CFE8E5",

      fg = "#272727",
      fg_dark = "#8796B0",
      fg_gutter = "#CFD8DC",
      fg_sidebar = "#272727",

      comment = "#90A4AE",
      guide = "#B0BEC5",
      active_guide = "#80CBC4",
      invisibles = "#E7EAEC",

      caret = "#272727",
      cursor = "#272727",

      red = "#FF5370",
      error_red = "#E53935",
      orange = "#F76D47",
      yellow = "#FFB62C",
      green = "#91B859",
      cyan = "#39ADB5",
      blue = "#6182B8",
      purple = "#7C4DFF",
      teal = "#80CBC4",
      steel = "#8796B0",
      brown = "#C17E70",

      git = {
        add = "#91B859",
        change = "#FFB62C",
        delete = "#E53935",
        ignored = "#E7EAEC",
      },

      diff = {
        add = "#E2F0D9",
        change = "#E6F0FA",
        delete = "#FCE4D6",
        text = "#C5DCFA",
      },
    }

    if config.transparent then
      colors.bg = "NONE"
      colors.bg_dark = "NONE"
    end

    return colors
  end
end

return M
