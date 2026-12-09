return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" }, -- if you use the mini.nvim suite
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
	---@module 'render-markdown'
	keys = {
		{ "<leader>mt", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown Preview" },
	}, ---@type render.md.UserConfig
	-- opts = {},
	opts = {
		-- The preview is enabled by default, but you can configure modes here
		enabled = true,
		render_modes = { "n", "c", "t" }, -- Modes where preview stays active (Normal, Command, Terminal)
	},
}
