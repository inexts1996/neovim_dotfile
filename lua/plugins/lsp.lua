return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        csharp_ls = {
          filetypes = { "cs" },
          init_options = {
            AutomaticWorkspaceInit = true,
          },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            return util.root_pattern("*.sln")(fname)
              or util.root_pattern("*.csproj")(fname)
              or vim.fs.dirname(vim.fs.find(".git", { path = fname, upward = true })[1])
          end,
        },
      },
    },
  },
}
