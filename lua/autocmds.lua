-- 自動処理(autocmd)はここにまとめる

local augroup = vim.api.nvim_create_augroup('user', {})

-- WSL: 挿入/コマンドラインを抜けたら IME を半角英数に戻す
-- zenhan.exe のパスは環境変数 ZENHAN で渡す。未設定なら PATH から探す
local zenhan = vim.env.ZENHAN or vim.fn.exepath('zenhan.exe')
if zenhan ~= '' and vim.uv.fs_stat(zenhan) then
  vim.api.nvim_create_autocmd({ 'InsertLeave', 'CmdlineLeave' }, {
    group = augroup,
    callback = function()
      vim.system({ zenhan, '0' }, { detach = true })
    end,
    desc = 'Turn off Windows IME when leaving insert/cmdline',
  })
end
