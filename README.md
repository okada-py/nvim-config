# nvim-new

大西配列 + 右手逆T字(r/tns)移動を前提に一から書き直している Neovim 設定。
旧設定(`~/.config/nvim`)と並行運用し、困らなくなったら入れ替える。

起動: `NVIM_APPNAME=nvim-new nvim`

## 構成

```
init.lua          … 読み込み順だけ
lua/options.lua   … 基本設定
lua/keymaps.lua   … 自分で決めたキー割り当て(全部ここ)
lua/autocmds.lua  … 自動処理
lua/plugins/      … プラグイン1機能 = 1ファイル(init.lua が読み込み口)
lua/lsp/          … LSP 設定(サーバー1つ = 1ファイル)
after/ftplugin/   … 言語ごとの設定(python: インデント4)
```

## ルール

1. 移動を最初に決める。後付けしない
2. 足すのは「無くて困った」ときだけ。旧設定から機械的に移植しない
3. 自分で決めたキーは `lua/keymaps.lua` に集約する
4. 役割ごとにファイルを分ける

## 段階

1. 骨組み: 基本設定・移動(右手逆T)・IME・クリップボード(プラグインなし) ✓
2. 必須: mini.deps / LSP / treesitter / 補完 / pick・files ✓ ← いまここ
3. 必要になったら追加
4. `nvim` と入れ替え(旧設定は git に残す)
