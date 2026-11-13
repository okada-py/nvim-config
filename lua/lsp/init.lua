vim.api.nvim_create_user_command(
  'LspHealth',
  'checkhealth vim.lsp',
  { desc = 'LSP health check' })

vim.diagnostic.config({
  virtual_text = true
})

-- LSP 用のキー(grd, <space>i, <space>k)は lua/keymaps.lua にある

vim.lsp.config('*', {
  root_markers = { '.git' },
  capabilities = require('mini.completion').get_lsp_capabilities(),
})

local dirname = vim.fn.stdpath('config') .. '/lua/lsp'
local lsp_names = {}

for file, ftype in vim.fs.dir(dirname) do
  -- process lua files (except init.lua)
  if ftype == 'file' and vim.endswith(file, '.lua') and file ~= 'init.lua' then
    local lsp_name = file:sub(1, -5) -- fname without '.lua'
    local ok, result = pcall(require, 'lsp.' .. lsp_name)
    if ok then
      vim.lsp.config(lsp_name, result)
      table.insert(lsp_names, lsp_name)
    else
      vim.notify('Error loading LSP: ' .. lsp_name .. '\n' .. result, vim.log.levels.WARN)
    end
  end
end

vim.lsp.enable(lsp_names)
