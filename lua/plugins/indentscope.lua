-- 今いるブロックのインデントに縦線を引く
-- ついでに使えるもの: ii / ai(ブロックの中身 / 境界の行ごと)、[i / ]i(ブロックの先頭行 / 末尾行へ)

MiniDeps.later(function()
  require('mini.indentscope').setup()
end)
