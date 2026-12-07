# 設定の全体マップ(旧設定)

> 旧設定(GitHub の `old` ブランチ)についての資料。今の設定の構成は README を参照。

Neovim 0.12 / プラグイン管理は mini.deps。行番号は 2026-11-13 時点の `init.lua`。

## 1. ファイル構成

```
init.lua                  … ほぼ全部ここ(697行)
lua/
  user_command.lua        … :InitLua(init.lua を開く)だけ
  bool_fn.lua             … vim.bool_fn.xxx() = vim.fn.xxx() の結果を true/false で返すヘルパー
  lsp/
    init.lua              … LSP 共通設定。lsp/ 内の他ファイルを自動で読み込んで有効化
    basedpyright.lua      … Python 型チェック
    ruff.lua              … Python リンタ/フォーマッタ
    ts_ls.lua             … TypeScript / JavaScript
    lua_ls.lua            … Lua(この設定ファイル自体の編集用)
after/ftplugin/
  python.lua              … インデント4、:Black と <space>I
  lua.lua                 … 空
docs/
  commands.md             … 忘れがちなコマンドメモ
  config-map.md           … このファイル
```

## 2. init.lua の中身(上から順)

| 行 | ブロック | 内容 |
|---|---|---|
| 1–19 | 基本オプション | クリップボード共有、分割は右/下、インデント2、scrolloff=3、whichwrap(h/l で行をまたぐ) |
| 21–34 | 準備 | user_command / bool_fn 読み込み、自前 augroup と `create_autocmd` ラッパー |
| 37–48 | 保存時 mkdir | 保存先ディレクトリがなければ作る(**※動いていない。§6 参照**) |
| 50–86 | 自作キーマップ | 貼り付け・削除・コマンドラインの Emacs 風移動・`<space>` 系(§3) |
| 88–114 | ターミナル | `<space>t` で右40%の専用ターミナルを開閉(中身は保持) |
| 116–126 | 自動再読込 | 外部(Claude等)で変更されたファイルを読み直す |
| 128–139 | IME オフ | 挿入/コマンドラインを抜けたら zenhan.exe で半角に |
| 141–158 | mini.deps 導入 | mini.nvim を自動 clone、`add/now/later` を定義 |
| 160–239 | 見た目・基盤 (now) | icons / **basics** / vimdoc-ja / statusline(cmdheight=0) / misc(Zoom) / notify / colorscheme minicyan |
| 241–277 | 表示の補助 | hipatterns(TODO等の強調) / cursorword / indentscope / trailspace(:Trim) |
| 279–330 | セッション・起動画面 | sessions + :Session* コマンド5種 / starter |
| 332–413 | 編集の補助 | pairs / surround / **ai**(テキストオブジェクト) / **clue**(キーのヒント表示) |
| 415–489 | LSP・補完 | lsp/ 読み込み / LspAttach(**※lsp/init.lua と重複**) / completion + fuzzy / Tab・Enter の補完挙動 / snippets |
| 491–550 | バッファ・ファイル操作 | tabline / bufremove(:Bufdelete) / **files**(:Files) / pick(`<space>f/b/h`、`:h` → Pick help) / visits |
| 552–569 | Git・オペレータ | diff / git(`<space>gs`) / operators(置換 `R`、交換 `g/`) |
| 571–617 | 移動・整形 | **jump**(f/t強化) / **jump2d**(`<CR>`) / animate / bracketed / splitjoin / **move** / align |
| 619–643 | ミニマップ | map(`mmt/mmf/mms`) |
| 645–687 | treesitter | lua/vim/vimdoc/python/js/ts/tsx をインストール、該当 filetype で有効化 |
| 689–697 | jupytext | .ipynb を `# %%` 形式で編集 |

`now()` = 起動時に即読み込み、`later()` = 起動後に遅延読み込み。

## 3. キーマップ一覧

### 自作(init.lua に直接書いてあるもの)

| モード | キー | 動作 |
|---|---|---|
| n | `p` / `P` | 貼り付けてカーソルを末尾へ |
| x | `p` / `P` | `p`=レジスタを汚さず貼る、`P`=通常の貼り付け(入れ替え) |
| n x | `x` | 削除(レジスタに入れない)。`xx` で行、`xw` で単語など |
| n | `X` | 行末まで削除(レジスタに入れない) |
| c | `<C-b>/<C-f>/<C-a>/<C-e>/<C-h>/<C-d>` | Emacs 風 ← → 行頭 行末 BS Del |
| c | `<C-n>/<C-p>` | 補完メニュー中は選択、それ以外は履歴 |
| c | `:h` + `h`… | `:h` と打つと Pick help に化ける |
| n | `<space>;` | 直前の : コマンドを再実行 |
| n | `<space>w` | 保存 |
| n | `<space>q` | タブを閉じる(なければウィンドウを閉じる) |
| n | `<space>t` | 専用ターミナル開閉 |
| n | `<space>f` | ファイル検索(git 管理下) |
| n | `<space>b` | バッファ一覧(`<C-d>` で削除) |
| n | `<space>h` | 最近開いたファイル(visits) |
| n x | `<space>gs` | カーソル位置の git 履歴 |
| n | `<space>i` | LSP で整形 |
| n | `<space>I` | black で整形(Python のみ) |
| n | `grd` | 定義へジャンプ |
| n x | `so` | 現在のファイルを :source |
| n | `mz` | 現在のウィンドウをズーム |
| n | `mmt/mmf/mms` | ミニマップ 表示/フォーカス/左右切替 |
| n | `RR` | 置換モード(本来の `R`) |
| n | `q:` | 無効(コマンドウィンドウ誤爆防止) |
| i | `<Tab>/<S-Tab>` | 補完中は選択、それ以外はインデント増減 |
| i | `<CR>` | 選択中の補完を確定、それ以外は改行 |
| i | `<C-k>` | スニペットの前の位置へ |

### プラグインが既定で足しているもの(主要なものだけ)

| プラグイン | キー | 動作 |
|---|---|---|
| mini.basics | `j` / `k` | 折り返し行単位で移動(カウントなし時) |
| mini.basics | `go` / `gO` | 下/上に空行を追加 |
| mini.basics | `gy` / `gp` | システムクリップボードへコピー/から貼り付け |
| mini.basics | `m` + 文字 | オプション切替(`mn` 行番号、`mr` 相対番号、`mw` 折り返し、`mh` 検索ハイライト、`ms` スペル など) |
| mini.basics | `<C-s>` | 保存 |
| mini.jump | `f F t T` | 複数行にまたがる。もう一度押すと次へ |
| mini.jump2d | `<CR>` | 画面内にラベルを出して飛ぶ |
| mini.surround | `sa sd sr sf sF sh sn` | 囲みの追加/削除/置換/検索/ハイライト/行数変更 |
| mini.splitjoin | `gS` / `ss` / `sj` | 引数の分割⇔結合 / 分割 / 結合 |
| mini.ai | `a` / `i` (+ `an in al il`) | テキストオブジェクト。自作: `B` バッファ全体、`D` 診断、`I` インデント、`L` 行、`N` 数値、`J` 日付 |
| mini.operators | `R` / `g/` / `g=` / `gm` / `gs` | 置換 / 交換 / 式評価 / 複製 / ソート |
| mini.align | `ga` / `gA` | 整列 |
| mini.move | `<M-h/j/k/l>` | 行・選択範囲を移動 |
| mini.bracketed | `[x` / `]x` | 前/次の x(b=バッファ, d=診断, q=quickfix, h=hunk など) |
| mini.diff | `gh` / `gH` | hunk を適用/取り消し |
| mini.files | `l` / `h` / `L` / `H` | 入る / 出る / 入って閉じる / 一番上まで出る |
| mini.files | `=` / `q` / `g?` | 変更を反映 / 閉じる / ヘルプ |
| mini.pick(中) | `<C-n>/<C-p>` `<CR>` `<C-s>` `<C-o>` `<C-t>` | 選択 / 開く / 横分割 / 縦分割(自作変更) / タブ |
| mini.snippets | `<C-j>` / `<C-l>` / `<C-k>` | 展開 / 次 / 前 |
| Neovim 標準 LSP | `K` `grn` `gra` `grr` `gri` `gO` | ホバー / 名前変更 / コードアクション / 参照 / 実装 / シンボル一覧 |

キーのヒント(mini.clue)が出るのは: `<space>` `g` `'` `` ` `` `"` `<C-w>` `[` `]` `z` `s` `m`、テキストオブジェクトの `i` `a`、挿入中の `<C-x>` `<C-r>`。
迷ったらこれらの先頭キーを押して待てば一覧が出る。

## 4. ユーザーコマンド一覧

| コマンド | 動作 | 定義場所 |
|---|---|---|
| `:InitLua` | init.lua を開く | lua/user_command.lua |
| `:Files` | ファイルエクスプローラ | init.lua |
| `:Bufdelete` | ウィンドウを残してバッファを削除 | init.lua |
| `:Zoom` | ウィンドウをズーム | init.lua |
| `:Trim` | 行末空白と末尾の空行を削除 | init.lua |
| `:NotifyHistory` | 通知の履歴 | init.lua |
| `:SessionWrite [名前]` / `:SessionLoad` / `:SessionDelete[!]` / `:SessionEscape` / `:SessionReveal` | セッション保存/読込/削除/離脱/現在名表示 | init.lua |
| `:LspHealth` | LSP の状態確認 | lua/lsp/init.lua |
| `:Black` | black で整形(Python) | after/ftplugin/python.lua |
| `:Pick xxx` / `:Git xxx` / `:DepsUpdate` など | 各 mini プラグイン標準 | — |

## 5. 大西配列(移動まわり)で影響がある箇所

移動キーの割り当てを変えるときに触る場所:

- mini.basics の `j/k`(行単位移動)
- mini.ai の `a/i` と mini.clue の `i/a` トリガー(413行付近)
- mini.files の `h/l/H/L`
- mini.move の `<M-h/j/k/l>`
- `whichwrap` の `h,l`(19行)
- mini.jump2d のラベル順(既定 `abc…z`)

## 6. 気になった点(未修正)

1. **保存時 mkdir が動いていない(42行)**
   `not vim.bool_fn.isdirectory(dir) == 0` は `(not 真偽値) == 0` と解釈され、常に false。
   `not vim.bool_fn.isdirectory(dir)` にすれば意図どおり動く。
2. **LspAttach の重複(420–432行)**
   `lsp/init.lua` に同じ `grd` / `<space>i` があり、そちらは「対応している LSP のときだけ」設定する、より丁寧な版。init.lua 側は消してよい。
3. **コメントと実際の位置のずれ**
   「〜と同じ later の中に追加」(191, 269, 419行)とあるが、実際は外に書かれている。動作は問題ないが、読むときに混乱する元。
4. `after/ftplugin/lua.lua` は空ファイル。
