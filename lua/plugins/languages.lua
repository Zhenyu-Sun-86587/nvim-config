return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ts_ls = { enabled = false },
        vtsls = { enabled = false },
        denols = { enabled = false },
        eslint = { enabled = false },
      },
    },
  },
}
