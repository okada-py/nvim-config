-- プラグインの読み込み口
-- mini.nvim(1つのリポジトリに多数の機能が入っている)を基本に、足りないものだけ別で入れる
-- 1機能 = 1ファイル。使うのをやめるときは下の require を消すだけ

-- mini.nvim を自動で取得し、mini.deps で管理する
local path_package = vim.fn.stdpath('data') .. '/site/'
local mini_path = path_package .. 'pack/deps/start/mini.nvim'
if not vim.uv.fs_stat(mini_path) then
  vim.cmd('echo "Installing `mini.nvim`" | redraw')
  vim.fn.system({ 'git', 'clone', '--filter=blob:none', 'https://github.com/echasnovski/mini.nvim', mini_path })
  vim.cmd('packadd mini.nvim | helptags ALL')
  vim.cmd('echo "Installed `mini.nvim`" | redraw')
end
require('mini.deps').setup({ path = { package = path_package } })

-- 見た目
require('plugins.colorscheme') -- 配色
require('plugins.icons')       -- アイコン
require('plugins.statusline')  -- 下の帯
require('plugins.tabline')     -- 上の帯
require('plugins.hipatterns')  -- TODO などの強調・色コード
require('plugins.cursorword')  -- 同じ単語に下線
require('plugins.indentscope') -- ブロックの縦線

-- 編集・操作
require('plugins.completion') -- 補完(mini.completion + mini.fuzzy)
require('plugins.pairs')      -- 括弧の自動入力(mini.pairs)
require('plugins.pick')       -- あいまい検索(mini.pick)
require('plugins.files')      -- ファイルエクスプローラ(mini.files)
require('plugins.treesitter') -- 構文ハイライト(nvim-treesitter)
