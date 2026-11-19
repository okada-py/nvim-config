-- 括弧・引用符の自動入力: ( を打つと () になり、間にカーソルが入る
-- 閉じ括弧を打つと重ならずに飛び越える。() の間で BS を押すと両方消える
-- () の間で Enter を押したときの整形は lua/keymaps.lua の「補完」欄の <CR> が担当

MiniDeps.later(function()
  require('mini.pairs').setup()
end)
