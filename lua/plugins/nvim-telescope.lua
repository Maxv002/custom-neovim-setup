return {
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = function()
			local telescope = require("telescope")
			local builtin = require("telescope.builtin")

			telescope.setup({
				defaults = {
					sorting_strategy = "ascending",
					layout_config = {
						prompt_position = "top",
					},
					file_ignore_patterns = {
						"node_modules",
						".git/",
					},
					initial_mode = "normal",
				},
				pickers = {
					find_files = {
						hidden = true,
					},
				},
			})
		end,
	},
}
