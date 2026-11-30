local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"

return {
  cmd = { mason_bin .. "/ruff", "server" },
  filetypes = { 'python' },
  root_markers = { "Pipfile", ".git" },
  init_options = {
    settings = {
      lint = {
        ignore = { "I001" },
      },
    },
  },
  -- Ruff exposes the same diagnostics through both push and pull. Neovim keeps
  -- those channels in separate namespaces, so prefer push to avoid duplicates.
  on_init = function(client)
    client.server_capabilities.diagnosticProvider = nil
  end,
}
