-- 基本設定(旧設定から「無いと困る」ものだけ移植)

-- OS とクリップボードを共有
vim.opt.clipboard = 'unnamedplus'

-- 分割は右/下に開く
vim.opt.splitright = true
vim.opt.splitbelow = true

-- インデントはスペース2つ
vim.opt.expandtab = true
vim.opt.shiftround = true
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.tabstop = 2

-- 大文字小文字: 小文字だけなら区別しない / 大文字を混ぜたら区別する(検索と補完の両方)
-- infercase: 補完で確定するとき、打ち始めた大文字小文字に合わせる
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.infercase = true

-- カーソルの上下に最低3行残してスクロール
vim.opt.scrolloff = 3

-- 行頭で ← / 行末で → を押すと前/次の行へ移る(旧設定と同じ)
--   h,l = t/s(中身は h/l)、<,> = 矢印キー、[,] = 挿入中の矢印キー、b,s = BS/スペース、~ = 大文字小文字切替
vim.opt.whichwrap = 'b,s,h,l,<,>,[,],~'

-- 左端に行番号を表示
vim.opt.number = true

-- カーソルのある行の背景色を変える
vim.opt.cursorline = true

-- 赤ぽちでのクリック・スクロールを使う
vim.opt.mouse = 'a'
