-- 構文ハイライト(nvim-treesitter main ブランチ)
-- パーサーの追加は下の languages に足す(ファイルタイプ名とパーサー名が違うものは filetypes 側にも)

local languages = { 'lua', 'vim', 'vimdoc', 'python', 'javascript', 'typescript', 'tsx' }
local filetypes = { 'lua', 'vim', 'vimdoc', 'python', 'javascript', 'typescript', 'typescriptreact' }

MiniDeps.later(function()
  MiniDeps.add({
    source = 'https://github.com/nvim-treesitter/nvim-treesitter',
    hooks = {
      post_checkout = function()
        vim.cmd.TSUpdate()
      end,
    },
  })

  local ts = require('nvim-treesitter')
  ts.setup({ install_dir = vim.fn.stdpath('data') .. '/site' })
  ts.install(languages)

  vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('user.treesitter', {}),
    pattern = filetypes,
    callback = function(args)
      pcall(vim.treesitter.start, args.buf)
    end,
    desc = 'Start treesitter highlighting',
  })
end)
