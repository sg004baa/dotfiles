return {
  use_mason = true,
  cmd = { "lua-language-server"},
  filetypes = { 'lua' },
  root_dir = function(bufnr, on_dir)
    local fname = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(fname, { '.git' })
    on_dir(root or vim.fn.fnamemodify(fname, ':h'))
  end,
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = {
          vim.api.nvim_get_runtime_file("lua", true),
        },
        checkThirdParty = false,
      },
      telemetry = {
        enable = false
      },
    },
  },
}
