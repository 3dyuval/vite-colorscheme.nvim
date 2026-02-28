local get_highlights = require("vite.highlights")

return function(M, resolve)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "vite"
  vim.o.background = M.mode == "light" and "light" or "dark"

  resolve()

  for group, opts in pairs(get_highlights(M)) do
    vim.api.nvim_set_hl(0, group, opts)
  end
end
