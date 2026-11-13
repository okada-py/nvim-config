-- 読み込み順だけを書くファイル。中身は lua/ 以下に置く
-- 起動: NVIM_APPNAME=nvim-new nvim

vim.loader.enable()

require('options')  -- 基本設定
require('keymaps')  -- 自分で決めたキー割り当て(全部ここ)
require('autocmds') -- 自動処理
require('plugins')  -- プラグイン(lua/plugins/)
require('lsp')      -- LSP(lua/lsp/。サーバーを足すときはファイルを1つ置くだけ)
