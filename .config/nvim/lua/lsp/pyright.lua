return {
  use_mason = true,
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { 'python' },
  root_markers = { "Pipfile", ".git" },
  settings = {
    python = { pythonPath = '.venv/bin/python' },
  },
}
