-- 自分で決めたキー割り当ては全部このファイルに書く
-- (プラグイン既定のキーは各 lua/plugins/*.lua 側で必要なら上書きする)

local map = vim.keymap.set
local nxo = { 'n', 'x', 'o' }

----------------------------------------------------------------------
-- 移動: 右手・逆T字(矢印キーと同じ形)
--
--   大西配列        QWERTY の位置
--       r               I
--     t n s           J K L
--
--   r=↑  t=←  n=↓  s=→
----------------------------------------------------------------------

-- 上下は折り返し行単位で動く(回数指定 5n などのときは実際の行単位)
-- オペレータ待機(d, c など)では行単位のまま
map({ 'n', 'x' }, 'r', function() return vim.v.count == 0 and 'gk' or 'k' end, { expr = true, desc = 'Up' })
map({ 'n', 'x' }, 'n', function() return vim.v.count == 0 and 'gj' or 'j' end, { expr = true, desc = 'Down' })
map('o', 'r', 'k', { desc = 'Up' })
map('o', 'n', 'j', { desc = 'Down' })
map(nxo, 't', 'h', { desc = 'Left' })
map(nxo, 's', 'l', { desc = 'Right' })

----------------------------------------------------------------------
-- 移動キーに押し出された役割の引っ越し先
--
--   n/N(検索 次/前)      → k/K
--   t/T(文字の手前まで)  → h/H
--   r  (1文字置換)        → l
--   s  (1文字消して挿入)  → なし(cl で代用。mini.surround を入れるときに起点を決める)
--   K  (LSP の説明表示)   → <space>k
--
--   大文字の R(置換モード)・S(行を消して挿入)は元のまま
--   Shift+← (T)・Shift+↓ (N) は今は何も割り当てていない(元の動きのまま)
--   j は空けてある
----------------------------------------------------------------------

map(nxo, 'k', 'n', { desc = 'Search next' })
map(nxo, 'K', 'N', { desc = 'Search previous' })
map(nxo, 'h', 't', { desc = 'Till char' })
map(nxo, 'H', 'T', { desc = 'Till char backward' })
map({ 'n', 'x' }, 'l', 'r', { desc = 'Replace char' })

-- 段階2で LSP を入れたら、Neovim 標準の K(説明表示)が上の K を上書きしないか確認する
map('n', '<space>k', function() vim.lsp.buf.hover() end, { desc = 'LSP hover' })

-- TODO: ウィンドウ移動(<C-w> + 方向)をどうするか
--   <C-w>r/t/n/s はそれぞれ 回転/最上へ/新規/分割 と既存機能があるので要検討

----------------------------------------------------------------------
-- 編集
----------------------------------------------------------------------

-- x を「レジスタ(=クリップボード)に入れない削除」オペレータにする
--   xx で行削除、xw で単語削除、xs で1文字削除 … d と同じ使い方でコピー内容を汚さない
map({ 'n', 'x' }, 'x', '"_d', { desc = 'Delete without yank' })
map('n', 'X', '"_D', { desc = 'Delete to end of line without yank' })
map('o', 'x', 'd', { desc = 'xx deletes line' }) -- x の直後の x を d 扱いにして xx = 行削除

----------------------------------------------------------------------
-- <space> 系
----------------------------------------------------------------------

map('n', '<space>w', '<cmd>write<cr>', { desc = 'Write' })
map('n', '<space>f', function() MiniPick.builtin.files({ tool = 'git' }) end, { desc = 'Find files (git)' })
map('n', '<space>b', function() MiniPick.builtin.buffers() end, { desc = 'Find buffers' })
map('n', '<space>i', function() vim.lsp.buf.format() end, { desc = 'Format buffer (LSP)' })

----------------------------------------------------------------------
-- LSP(Neovim 標準: grn 名前変更 / gra コードアクション / grr 参照 / gri 実装 / gO シンボル)
----------------------------------------------------------------------

map('n', 'grd', function() vim.lsp.buf.definition() end, { desc = 'Go to definition' })

----------------------------------------------------------------------
-- 補完(mini.completion)
----------------------------------------------------------------------

-- 候補が出ているとき Tab/S-Tab で選択、出ていないときはインデント増減
map('i', '<tab>', function()
  return vim.fn.pumvisible() == 1 and '<c-n>' or '<c-t>'
end, { expr = true, desc = 'Next item / indent' })
map('i', '<s-tab>', function()
  return vim.fn.pumvisible() == 1 and '<c-p>' or '<c-d>'
end, { expr = true, desc = 'Previous item / dedent' })

-- Enter: 候補を選んでいれば確定、選んでいなければ候補を閉じて改行
-- 候補が出ていないときは mini.pairs の改行({} の間なら閉じ括弧を次の行へ送る)
map('i', '<cr>', function()
  if vim.fn.pumvisible() == 0 then
    return MiniPairs and MiniPairs.cr() or '<cr>'
  end
  return vim.fn.complete_info({ 'selected' }).selected ~= -1 and '<c-y>' or '<c-y><cr>'
end, { expr = true, desc = 'Accept item / newline' })
