-- あいまい検索(ファイル・バッファ・ヘルプなど)
-- 呼び出しキー(<space>f / <space>b)は lua/keymaps.lua
-- 検索窓の中: <C-n>/<C-p> で選択、<CR> で開く、<C-s> 横分割、<C-o> 縦分割、<C-t> タブ

MiniDeps.later(function()
  require('mini.pick').setup({
    mappings = {
      -- 既定の <C-v> は Windows Terminal の貼り付けと競合するので <C-o>("open in vsplit")に
      choose_in_vsplit = '<C-o>',
    },
  })

  -- vim.ui.select(LSP のコードアクション選択など)も mini.pick で出す
  vim.ui.select = MiniPick.ui_select
end)
