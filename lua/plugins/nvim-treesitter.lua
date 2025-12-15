return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function ()
  	local config = require("nvim-treesitter.config")
	config.setup({
		ensure_installed = {"lua", "python", "svelte"},
		highlight = { enable = true },
		indent = { enable = true },
	})
  end
}

