# vite-colorscheme.nvim

Neovim colorscheme inspired by [vite.dev](https://vite.dev) (VoidZero design).

## Install

```lua
-- lazy.nvim
{
  "3dyuval/vite-colorscheme.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
}
```

## Options

```lua
opts = {
  mode = "dark",       -- "dark" or "light"
  dimmed = false,       -- desaturated variant
  transparent = false,  -- transparent background
  styles = {
    comments  = { italic = true },
    keywords  = { bold = false },
    functions = { bold = true },
    variables = {},
  },
  colors = {},          -- override any palette color
  highlights = {},      -- override any highlight group
}
```

### Variants

4 variants from a `mode` x `dimmed` matrix:

| | `dimmed = false` | `dimmed = true` |
|---|---|---|
| `mode = "dark"` | dark | dark dimmed |
| `mode = "light"` | light | light dimmed |

## Architecture

```
colors/vite.lua         <- :colorscheme vite
lua/vite.lua            <- config + setup
lua/vite/options.lua    <- 4 color palettes
lua/vite/merge.lua      <- metatable overlay (user overrides shadow defaults)
lua/vite/highlights.lua <- all highlight groups
lua/vite/load.lua       <- applies highlights to nvim
```

Color resolution uses metatables: user overrides in `colors = {}` shadow palette defaults via `__index`, so only what you specify gets replaced.
