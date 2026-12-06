local mason_path = vim.fn.stdpath("data") .. "/mason/bin/"
local dirname = vim.fn.stdpath('config') .. '/lua/lsp'
local lsp_names = {}

for file, ftype in vim.fs.dir(dirname) do
  if ftype == 'file' and vim.endswith(file, '.lua') and file ~= 'init.lua' then
    local lsp_name = file:sub(1, -5)
    local ok, result = pcall(require, 'lsp.' .. lsp_name)
    if ok then
      if result.use_mason then
        result.cmd[1] = mason_path .. result.cmd[1]
      end
      vim.lsp.config(lsp_name, result)
      table.insert(lsp_names, lsp_name)
    else
      vim.notify('Error loading LSP: ' .. lsp_name .. '\n' .. result, vim.log.levels.WARN)
    end
  end
end

vim.lsp.enable(lsp_names)
