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

-- カーソルの上下に最低3行残してスクロール
vim.opt.scrolloff = 3

-- 左端に行番号を表示
vim.opt.number = true

-- 赤ぽちでのクリック・スクロールを使う
vim.opt.mouse = 'a'
