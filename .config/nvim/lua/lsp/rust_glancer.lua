
return {
  -- TODO: use Mason if fixed below
  -- https://github.com/mason-org/mason-registry/pull/18337
  cmd = { "rust-glancer", "lsp" },
  filetypes = { "rust" },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local manifests = vim.fs.find("Cargo.toml", { path = fname, upward = true, limit = math.huge })
    local workspace_root

    for _, manifest in ipairs(manifests) do
      local content = table.concat(vim.fn.readfile(manifest), "\n")
      if content:match("%[workspace%]") then
        workspace_root = vim.fs.dirname(manifest)
      end
    end

    on_dir(workspace_root or (manifests[1] and vim.fs.dirname(manifests[1]) or vim.fs.dirname(fname)))
  end,
  init_options = {
    diagnostics = {
      onStartup = true,
      onSave = true,
    },
  },
}
