# Neovim Config

A powerful and highly customizable Neovim configuration based on Lua, using Lazy.nvim as the plugin manager.

## 🚀 Installation

### Prerequisites

- Neovim >= 0.12.0
- Git >= 2.31.0
- Cargo
- Node.js >= v20.0.0
- tree-sitter-cli
- Python >= 3.12

### Install Dependencies

```bash
# Install tree-sitter-cli using Cargo
cargo install --locked tree-sitter-cli
```

### Installation Steps

1. Backup existing configuration

```bash
mv ~/.config/nvim ~/.config/nvim.backup
```

2. Clone this configuration

```bash
git clone https://github.com/Waitzz/nvim.git ~/.config/nvim
```

3. Start Neovim

```bash
nvim
```

Lazy.nvim will automatically install all plugins.

## 📁 Configuration Structure

```
~/.config/nvim/
├── init.lua           # Entry point: options → plugin → keymaps → lsp
├── lsp/               # Per-server LSP configs (auto-discovered by vim.lsp)
├── lua/
│   ├── plugin.lua     # lazy.nvim bootstrap and setup ({ import = "plugins" })
│   ├── option.lua     # Basic options settings
│   ├── keymap.lua     # Global keybindings
│   ├── lsp.lua        # LSP configuration
│   └── plugins/       # Plugin specs (one plugin per file, auto-imported)
└── README.md           # Project documentation
```

## 🎨 Customization

### Change Theme

Modify the theme in `lua/plugins/catppuccin.lua` (the `vim.cmd.colorscheme()` call in `config`):

```lua
vim.cmd.colorscheme("catppuccin-mocha")  -- Change to your preferred flavour
```

### Add Plugins

Add a new file in `lua/plugins/` (one plugin per file, e.g. `lua/plugins/my-plugin.lua`):

```lua
{
    "author/plugin-name",
    opts = {}, -- configuration table, lazy.nvim calls setup(opts) automatically
}
```

### Custom Options

Modify basic options and settings in `lua/option.lua`.