return {
  cmd = { 'typescript-language-server', '--stdio' },
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  -- 共通設定の '.git' だとリポジトリ直下がルートになり frontend/tsconfig.json が使われないため上書きする
  root_markers = { 'tsconfig.json', 'package.json' },
}
