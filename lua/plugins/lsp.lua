return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bash_ls = { enabled = false },
        ts_ls = {
          cmd_env = {
            NODE_OPTIONS = "--max-old-space-size=224",
          },
          init_options = {
            preferences = {
              includePackageJsonAutoImports = "off",
            },
          },
        },
        lua_ls = {
          settings = {
            Lua = {
              runtime = { version = "LuaJIT" },
              workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
              },
              diagnostics = { globals = { "vim" } },
              telemetry = { enable = false },
              completion = { callSnippet = "Replace" },
              hint = { enable = true, setType = true },
            },
          },
        },
      },
    },
  },
}
