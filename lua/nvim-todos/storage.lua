-- storage.lua: Handle reading and writing todos to disk

local M = {}

-- Get the path to the todos file (user-level, not project-specific)
function M.get_todos_path()
	local data_path = vim.fn.stdpath("data")
	return data_path .. "/nvim-todos.json"
end

-- Read todos from disk
function M.load_todos()
	local path = M.get_todos_path()
	local file = io.open(path, "r")

	if not file then
		return {}
	end

	local content = file:read("*all")
	file:close()

	if content == "" then
		return {}
	end

	local ok, todos = pcall(vim.json.decode, content)
	if not ok then
		vim.notify("Failed to parse todos file", vim.log.levels.ERROR)
		return {}
	end

	return todos or {}
end

-- Save todos to disk
function M.save_todos(todos)
	local path = M.get_todos_path()
	local file = io.open(path, "w")

	if not file then
		vim.notify("Failed to open todos file for writing", vim.log.levels.ERROR)
		return false
	end

	local content = vim.json.encode(todos)
	file:write(content)
	file:close()

	return true
end

return M
