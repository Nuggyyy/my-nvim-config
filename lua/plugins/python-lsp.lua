return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = { enabled = false },
        basedpyright = {
          before_init = function(_, config)
            local candidates = {
              vim.fs.joinpath(config.root_dir, ".venv", "bin", "python"),         -- Linux/macOS
              vim.fs.joinpath(config.root_dir, ".venv", "Scripts", "python.exe"), -- Windows
            }
            for _, python in ipairs(candidates) do
              if vim.uv.fs_stat(python) then
                config.settings = config.settings or {}
                config.settings.python = config.settings.python or {}
                config.settings.python.pythonPath = python
                break
              end
            end
          end,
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
