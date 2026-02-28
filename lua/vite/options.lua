-- Colors organized by semantic role: bg, highlight (bright), dimmed (muted), neutral
-- Derived from vite.dev (VoidZero design)
-- 2x2 matrix: mode (dark/light) x dimmed (false/true)
local M = {}

M.dark = {
  bg = {
    darkest = "#070510",
    normal = "#0c0912",
    highlight = "#14121a",
    visual = "#3b3440",
    cursor_line = "#14121a",
    border = "#2e2e32",
  },
  highlight = {
    fg = "#ffffff",
    green = "#22ff73",
    green_light = "#5fbf7a",
    teal = "#827a89",
    yellow = "#f9b44e",
    blue = "#6c3bff",
    purple_deep = "#370a7f",
  },
  dimmed = {
    fg = "#827a89",
    green = "#1a5e3a",
    green_dark = "#144a2e",
    teal = "#6e6578",
    purple = "#b39aff",
    amber = "#f9b44e",
    yellow = "#f9b44e",
    yellow_muted = "#c9a46a",
    dark_muted = "#5a4f63",
  },
  neutral = {
    fg = "#c4bfcc",
    line_nr = "#5a4f63",
    gray = "#98989f",
    gray_dim = "#67676c",
  },
}

M.dark_dimmed = {
  bg = {
    darkest = "#070510",
    normal = "#0c0912",
    highlight = "#14121a",
    visual = "#3b3440",
    cursor_line = "#14121a",
    border = "#333338",
  },
  highlight = {
    fg = "#d4cfdb",
    green = "#5fbf7a",
    green_light = "#4a9963",
    teal = "#6e6578",
    yellow = "#c9a46a",
    blue = "#6848b8",
    purple_deep = "#2d0a68",
  },
  dimmed = {
    fg = "#6e6578",
    green = "#1a4a2e",
    green_dark = "#123a22",
    teal = "#5a5260",
    purple = "#9a8ac8",
    amber = "#c9a46a",
    yellow = "#c9a46a",
    yellow_muted = "#a08858",
    dark_muted = "#4a4250",
  },
  neutral = {
    fg = "#a09aa8",
    line_nr = "#4a4250",
    gray = "#88888f",
    gray_dim = "#5a5a5f",
  },
}

M.light = {
  bg = {
    darkest = "#f4f3ec",
    normal = "#ffffff",
    highlight = "#eeedf0",
    visual = "#d8d5dd",
    cursor_line = "#f4f3ec",
    border = "#e2e2e3",
  },
  highlight = {
    fg = "#16171d",
    green = "#18794e",
    green_light = "#2d8c5e",
    teal = "#605868",
    yellow = "#915930",
    blue = "#6c3bff",
    purple_deep = "#370a7f",
  },
  dimmed = {
    fg = "#605868",
    green = "#5a9a78",
    green_dark = "#7ab395",
    teal = "#706878",
    purple = "#5a32a8",
    amber = "#7a4520",
    yellow = "#7a4520",
    yellow_muted = "#8a5a38",
    dark_muted = "#706878",
  },
  neutral = {
    fg = "#3a3440",
    line_nr = "#b0abb5",
    gray = "#67676c",
    gray_dim = "#98989f",
  },
}

M.light_dimmed = {
  bg = {
    darkest = "#f4f3ec",
    normal = "#ffffff",
    highlight = "#eeedf0",
    visual = "#d8d5dd",
    cursor_line = "#f4f3ec",
    border = "#d5d5d8",
  },
  highlight = {
    fg = "#3a3540",
    green = "#3d8a62",
    green_light = "#4a9670",
    teal = "#9a9299",
    yellow = "#a07050",
    blue = "#7a5cbf",
    purple_deep = "#4a2090",
  },
  dimmed = {
    fg = "#9a9299",
    green = "#9cc5ad",
    green_dark = "#b5d4c4",
    teal = "#aaa5ae",
    purple = "#8a6fb0",
    amber = "#a07050",
    yellow = "#a07050",
    yellow_muted = "#b08868",
    dark_muted = "#aaa5ae",
  },
  neutral = {
    fg = "#605a68",
    line_nr = "#c0bbc5",
    gray = "#7a7a80",
    gray_dim = "#a5a5aa",
  },
}

return M
