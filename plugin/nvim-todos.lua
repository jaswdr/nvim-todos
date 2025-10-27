-- nvim-todos: Simple TODO list manager for Neovim
-- User-level todos with floating window UI

-- Prevent loading the plugin twice
if vim.g.loaded_nvim_todos then
	return
end
vim.g.loaded_nvim_todos = true

-- Require the UI module
local ui = require("nvim-todos.ui")

-- Create the TodosToggle command
vim.api.nvim_create_user_command("TodosToggle", function()
	ui.toggle()
end, { desc = "Toggle TODOs window" })

-- Set up default keymap <leader>t
vim.keymap.set("n", "<leader>t", function()
	ui.toggle()
end, { noremap = true, silent = true, desc = "Toggle TODOs" })
