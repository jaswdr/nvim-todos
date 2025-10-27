-- ui.lua: Floating window UI for todos

local storage = require("nvim-todos.storage")

local M = {}

-- State
M.buf = nil
M.win = nil
M.todos = {}

-- Create a centered floating window
function M.create_window()
	-- Get editor dimensions
	local width = vim.o.columns
	local height = vim.o.lines

	-- Calculate window size (40% width, 60% height)
	local win_width = math.floor(width * 0.4)
	local win_height = math.floor(height * 0.6)

	-- Calculate starting position (centered)
	local row = math.floor((height - win_height) / 2)
	local col = math.floor((width - win_width) / 2)

	-- Create buffer
	M.buf = vim.api.nvim_create_buf(false, true) -- not listed, scratch buffer

	-- Buffer options
	vim.api.nvim_buf_set_option(M.buf, "bufhidden", "wipe")
	vim.api.nvim_buf_set_option(M.buf, "filetype", "todos")

	-- Window options
	local opts = {
		relative = "editor",
		width = win_width,
		height = win_height,
		row = row,
		col = col,
		style = "minimal",
		border = "rounded",
		title = " TODOs ",
		title_pos = "center",
	}

	-- Create window
	M.win = vim.api.nvim_open_win(M.buf, true, opts)

	-- Window options
	vim.api.nvim_win_set_option(M.win, "cursorline", true)
	vim.api.nvim_win_set_option(M.win, "number", false)
	vim.api.nvim_win_set_option(M.win, "relativenumber", false)

	-- Set up keymaps
	M.set_keymaps()
end

-- Render todos to buffer
function M.render()
	if not M.buf or not vim.api.nvim_buf_is_valid(M.buf) then
		return
	end

	local lines = {}
	table.insert(lines, "# My TODOs")
	table.insert(lines, "")
	table.insert(lines, "Press 'a' to add, 'e' to edit, 'd' to delete, '<Space>' to toggle, 'q' to quit")
	table.insert(lines, "")

	if #M.todos == 0 then
		table.insert(lines, "No todos yet! Press 'a' to add one.")
	else
		for i, todo in ipairs(M.todos) do
			local checkbox = todo.done and "[x]" or "[ ]"
			table.insert(lines, string.format("%d. %s %s", i, checkbox, todo.text))
		end
	end

	-- Set buffer lines (make it modifiable temporarily)
	vim.api.nvim_buf_set_option(M.buf, "modifiable", true)
	vim.api.nvim_buf_set_lines(M.buf, 0, -1, false, lines)
	vim.api.nvim_buf_set_option(M.buf, "modifiable", false)
end

-- Get todo index at current cursor line
function M.get_todo_at_cursor()
	local line = vim.api.nvim_win_get_cursor(M.win)[1]
	-- Todos start at line 5 (after header)
	local todo_idx = line - 4
	if todo_idx >= 1 and todo_idx <= #M.todos then
		return todo_idx
	end
	return nil
end

-- Add new todo
function M.add_todo()
	vim.ui.input({ prompt = "New TODO: " }, function(text)
		if text and text ~= "" then
			table.insert(M.todos, { text = text, done = false })
			storage.save_todos(M.todos)
			M.render()
		end
	end)
end

-- Edit todo
function M.edit_todo()
	local idx = M.get_todo_at_cursor()
	if not idx then
		vim.notify("No todo at cursor", vim.log.levels.WARN)
		return
	end

	local todo = M.todos[idx]
	vim.ui.input({ prompt = "Edit TODO: ", default = todo.text }, function(text)
		if text and text ~= "" then
			M.todos[idx].text = text
			storage.save_todos(M.todos)
			M.render()
		end
	end)
end

-- Delete todo
function M.delete_todo()
	local idx = M.get_todo_at_cursor()
	if not idx then
		vim.notify("No todo at cursor", vim.log.levels.WARN)
		return
	end

	table.remove(M.todos, idx)
	storage.save_todos(M.todos)
	M.render()
	vim.notify("Todo deleted", vim.log.levels.INFO)
end

-- Toggle todo done status
function M.toggle_todo()
	local idx = M.get_todo_at_cursor()
	if not idx then
		vim.notify("No todo at cursor", vim.log.levels.WARN)
		return
	end

	M.todos[idx].done = not M.todos[idx].done
	storage.save_todos(M.todos)
	M.render()
end

-- Close window
function M.close()
	if M.win and vim.api.nvim_win_is_valid(M.win) then
		vim.api.nvim_win_close(M.win, true)
	end
	M.win = nil
	M.buf = nil
end

-- Set up buffer-local keymaps
function M.set_keymaps()
	local opts = { noremap = true, silent = true, buffer = M.buf }

	vim.keymap.set("n", "a", M.add_todo, opts)
	vim.keymap.set("n", "e", M.edit_todo, opts)
	vim.keymap.set("n", "d", M.delete_todo, opts)
	vim.keymap.set("n", "<Space>", M.toggle_todo, opts)
	vim.keymap.set("n", "q", M.close, opts)
	vim.keymap.set("n", "<Esc>", M.close, opts)
end

-- Toggle the todo window
function M.toggle()
	-- If window is open, close it
	if M.win and vim.api.nvim_win_is_valid(M.win) then
		M.close()
		return
	end

	-- Load todos
	M.todos = storage.load_todos()

	-- Create and show window
	M.create_window()
	M.render()
end

return M
