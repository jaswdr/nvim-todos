# nvim-todos

A simple, user-level TODO list manager for Neovim with a centered floating window UI and syntax highlighting.

## Features

- 📝 User-level todos (same list across all projects)
- 🪟 Centered floating window (not full-screen)
- ✅ Create, edit, delete, and toggle todos
- 🎨 Syntax highlighting for better visibility
- ⌨️ Simple keybindings

## LazyVim Setup

Add to `~/.config/nvim/lua/plugins/nvim-todos.lua`:

```lua
return {
  'jaswdr/nvim-todos',
  keys = {
    { "<leader>t", desc = "Toggle TODOs" },
  },
  config = function()
    require("nvim-todos").setup()
  end,
}
```

## Usage

### Opening the TODO List

Press `<leader>t` or run `:TodosToggle`

### Keybindings (in TODO window)

- `a` - Add new todo
- `e` - Edit todo at cursor
- `d` - Delete todo at cursor
- `<Space>` - Toggle todo done/undone
- `q` or `<Esc>` - Close window

## Storage

Todos are stored in `~/.local/share/nvim/nvim-todos.json` (or your configured data directory). This ensures your todos persist across:

- Different projects
- Neovim sessions
- Directory changes

## How It Works

### Storage Layer (`lua/nvim-todos/storage.lua`)

- Reads/writes todos from user data directory
- Uses JSON for simple, human-readable storage
- Demonstrates file I/O and `vim.fn.stdpath()`

### UI Layer (`lua/nvim-todos/ui.lua`)

- Creates centered floating window
- Handles rendering and user interactions
- Demonstrates `vim.api.nvim_open_win()`, buffer manipulation, and `vim.ui.input()`

### Syntax Highlighting (`syntax/todos.vim`)

- Custom filetype for todos buffer
- Highlights headers, checkboxes, and numbers
- Shows how to integrate custom syntax files

## Learning Points

This plugin demonstrates:

- Creating floating windows with `vim.api.nvim_open_win()`
- Buffer-local keymaps
- User commands
- File I/O with Lua
- JSON encoding/decoding
- Custom syntax highlighting
- `vim.ui.input()` for user prompts
- Modular plugin structure

## Example Screenshot

```
┌─────────────── TODOs ───────────────┐
│ # My TODOs                          │
│                                     │
│ Press 'a' to add, 'e' to edit...   │
│                                     │
│ 1. [ ] Learn Neovim plugin dev     │
│ 2. [x] Create auto-save plugin     │
│ 3. [ ] Build todo list manager     │
└─────────────────────────────────────┘
```

## License

MIT
