-- ファイルエクスプローラ(:Files で開く)
-- 中では普通のバッファと同じく編集でき、= で変更(作成・名前変更・削除)を反映、q で閉じる
-- 上下は普段どおり r/n。左右は移動キーに合わせて t(出る)/ s(入る)

MiniDeps.now(function()
  require('mini.files').setup({
    mappings = {
      go_in = 's',       -- → フォルダに入る / ファイルを開く
      go_in_plus = 'S',  -- → ファイルを開いてエクスプローラを閉じる
      go_out = 't',      -- ← 親フォルダへ
      go_out_plus = 'T', -- ← 親フォルダへ(右側の列を閉じる)
    },
  })

  vim.api.nvim_create_user_command('Files', function()
    MiniFiles.open()
  end, { desc = 'Open file explorer' })
end)
