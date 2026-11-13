-- 下の帯: モード / git ブランチ・差分 / 診断件数 / ファイル名 / 位置 など

MiniDeps.now(function()
  require('mini.statusline').setup()

  -- ウィンドウを分割しても帯は画面下に1本だけ
  vim.opt.laststatus = 3
end)
