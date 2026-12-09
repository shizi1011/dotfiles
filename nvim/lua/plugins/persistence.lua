return -- Lua
{
	"folke/persistence.nvim",
	event = "BufReadPre", -- this will only start session saving when an actual file was opened
	opts = {
		-- add any custom options here
	},
	-- init = function()
	-- 	-- Automatically load the session for the current directory on startup
	-- 	vim.schedule(function()
	-- 		if vim.fn.argc() == 0 then -- only load if neovim was opened without file arguments
	-- 			require("persistence").load()
	-- 		end
	-- 	end)
	-- end,
}
