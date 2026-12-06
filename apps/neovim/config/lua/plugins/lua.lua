return {
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = {},
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        lua_ls = {},
      },
    },
  },
}
