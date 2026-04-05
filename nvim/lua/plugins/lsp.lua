return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = { enabled = false },
      clangd = {
        mason = false,
        cmd = { "clangd", "--query-driver=/usr/bin/clang++", "--compile-commands-dir=build" },
      },
      basedpyright = {
        settings = { basedpyright = { analysis = { typeCheckingMode = "off", disableOrganizeImports = true } } },
      },
      rust_analyzer = {
        cmd = { "rust-analyzer" },
      },
    },
  },
}
