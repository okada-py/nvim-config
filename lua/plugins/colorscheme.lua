-- 配色: mini.nvim 付属の minicyan(旧設定と同じ)
-- 他の候補: miniautumn / miniblue / minischeme / minispring / minisummer / miniwinter / randomhue(起動ごとに変わる)
-- その場で試すなら :colorscheme minispring のように打つ

MiniDeps.now(function()
  vim.cmd.colorscheme('minicyan')
end)
