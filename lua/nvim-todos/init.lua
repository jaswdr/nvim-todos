-- init.lua: Main module for nvim-todos

local M = {}

-- Setup function
function M.setup(opts)
	opts = opts or {}

	-- Set up the todos filetype
	vim.filetype.add({
		extension = {
			todos = "todos",
		},
	})

	-- You can add custom configuration here if needed
	M.config = vim.tbl_deep_extend("force", {
		-- Default config options can go here
	}, opts)
end

return M
