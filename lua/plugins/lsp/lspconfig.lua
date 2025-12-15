return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "pyright",
        "svelte",
        "ts_ls",
      },
      automatic_installation = true,
    })

    vim.lsp.config("lua_ls", {})
    vim.lsp.config("pyright", {})
    vim.lsp.config("svelte", {})
    vim.lsp.config("ts_ls", {})

    vim.lsp.enable({
      "lua_ls",
      "pyright",
      "svelte",
      "ts_ls",
    })
  end,
}

