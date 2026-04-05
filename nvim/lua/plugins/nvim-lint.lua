return {
  "mfussenegger/nvim-lint",
  event = "LazyFile",
  opts = {
    events = { "BufWritePost", "BufReadPost" },
    linters_by_ft = {
      python = { "mypy" },
    },
  },
}
