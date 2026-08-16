# Sublime Material Theme (Neovim)

#### All credit goes to [Mattia Astorino](https://github.com/equinusocio/material-theme) for originally developing this amazing theme for Sublime Text.

This repository provides exact ports of the **Sublime Material Theme** (Dark & Light variants) for both **VS Code** and **Neovim** (Lua).

* [The original Sublime Text repo](https://github.com/equinusocio/material-theme)

---

## Previews

### Dark

### Light 

---

## ⚡ Neovim Quickstart

This repository includes a full, native Lua color scheme for **Neovim 0.8+ / 0.9+ / 0.10+ / 0.12+**.

### 📦 Installation

#### Option 1: Using Neovim 0.12+ Native Package Manager (`vim.pack`)

Add to your `init.lua`:

```lua
vim.pack.add({
  "TheAjaykrishnanR/sublime-material-theme.nvim",
})

require("sublime-material").setup({
  style = "dark", -- "dark" or "light"
})
vim.cmd.colorscheme("sublime-material")
```

#### Option 2: Using Native `pack` directory (Zero plugin manager needed)

Clone directly into Neovim's `pack/plugins/start` directory:

**Linux / macOS:**
```bash
git clone https://github.com/TheAjaykrishnanR/sublime-material-theme.nvim.git \
  "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/plugins/start/sublime-material-theme.nvim"
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/TheAjaykrishnanR/sublime-material-theme.nvim.git `
  "$env:LOCALAPPDATA\nvim-data\site\pack\plugins\start\sublime-material-theme.nvim"
```

Then in your `init.lua`:
```lua
require("sublime-material").setup({ style = "dark" })
vim.cmd.colorscheme("sublime-material")
```

*(If cloned into `pack/plugins/opt/` instead, call `vim.cmd("packadd! sublime-material-theme.nvim")` before setting colorscheme.)*

#### Option 3: Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "TheAjaykrishnanR/sublime-material-theme.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("sublime-material").setup({
      style = "dark", -- "dark" or "light"
      transparent = false,
    })
    vim.cmd("colorscheme sublime-material")
  end,
}
```

#### Option 4: Using [packer.nvim](https://github.com/wbthomason/packer.nvim) or [vim-plug](https://github.com/junegunn/vim-plug)

```lua
-- packer.nvim
use { "TheAjaykrishnanR/sublime-material-theme.nvim" }

-- vim-plug
Plug 'TheAjaykrishnanR/sublime-material-theme.nvim'
```

---

### 🎨 Available Commands

- `:colorscheme sublime-material` - Loads theme based on `vim.o.background` or setup config style.
- `:colorscheme sublime-material-dark` - Force load Dark variant.
- `:colorscheme sublime-material-light` - Force load Light variant.

---

### ⚙️ Configuration Options

Default settings:

```lua
require("sublime-material").setup({
  style = "dark",       -- "dark" | "light"
  transparent = false,  -- Disable background color for transparent terminal support
  term_colors = true,   -- Enable terminal colors (vim.g.terminal_color_*)
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})
```

---

### 📊 Lualine Integration

To use the matching statusline theme with [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim):

```lua
require("lualine").setup({
  options = {
    theme = "sublime-material",
  }
})
```

---

## 🛠️ Features supported in Neovim

- ✅ Full **Treesitter** highlighting (`@variable`, `@keyword`, `@function`, `@string`, `@markup`, etc.)
- ✅ **LSP Diagnostics** & **LSP Semantic Tokens**
- ✅ Popular plugin support:
  - **Telescope.nvim**
  - **NvimTree.lua** & **Neo-tree.nvim**
  - **GitSigns.nvim**
  - **nvim-cmp**
  - **Indent-blankline.nvim** (`ibl`)
  - **WhichKey.nvim**
  - **Flash.nvim** / **Hop.nvim**
  - **Trouble.nvim**
  - **nvim-notify**
- ✅ Native terminal colors (`:terminal`)

---

If you have any change requests feel free to create an issue [here](https://github.com/TheAjaykrishnanR/sublime-material-theme.nvim/issues).

**Enjoy!**
