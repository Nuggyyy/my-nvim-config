return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = { enabled = false },
        basedpyright = {
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "standard",    -- "off", "basic", "standard", "strict", "recommended", "all"
                diagnosticMode = "openFilesOnly", -- only check files you have open
                diagnosticSeverityOverrides = {
                  reportAny = "none",
                  reportUnusedCallResult = "none",
                  reportUnusedVariable = "none",
                },
              },
            },
          },
        },
      },
    },
  },
}
