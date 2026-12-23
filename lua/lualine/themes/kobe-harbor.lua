-- Status line for lualine, which picks this up by the colorscheme's name.
-- Its automatic theme guesses from Light Modern's pale greys and ends up
-- with light grey text on white.
local fg, panel, border, dim = "#3B3B3B", "#F8F8F8", "#E5E5E5", "#616161"

local function mode(color)
  return {
    a = { fg = "#FFFFFF", bg = color, gui = "bold" },
    b = { fg = fg, bg = border },
    c = { fg = fg, bg = panel },
  }
end

return {
  normal = mode("#005FB8"),
  insert = mode("#107C10"),
  visual = mode("#AF00DB"),
  replace = mode("#CD3131"),
  command = mode("#795E26"),
  terminal = mode("#267F99"),
  inactive = {
    a = { fg = dim, bg = panel },
    b = { fg = dim, bg = panel },
    c = { fg = dim, bg = panel },
  },
}
