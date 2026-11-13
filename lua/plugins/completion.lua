-- 補完: 入力中に候補を自動表示。LSP の候補はあいまい一致で並べ替える
-- Tab / Enter の挙動は lua/keymaps.lua の「補完」欄

MiniDeps.now(function()
  require('mini.fuzzy').setup()
  require('mini.completion').setup({
    lsp_completion = {
      process_items = MiniFuzzy.process_lsp_items,
    },
  })

  -- LSP が無いときの補完元: 現在/他ウィンドウ/辞書/バッファ/未ロードバッファ
  vim.opt.complete = { '.', 'w', 'k', 'b', 'u' }
  vim.opt.completeopt:append('fuzzy')
  vim.opt.dictionary:append('/usr/share/dict/words')
end)
