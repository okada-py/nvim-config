-- 特定の文字列を強調: TODO / FIXME / HACK / NOTE と、#rrggbb の色コード(その色で塗る)

MiniDeps.later(function()
  local hipatterns = require('mini.hipatterns')
  local words = require('mini.extra').gen_highlighter.words
  hipatterns.setup({
    highlighters = {
      fixme = words({ 'FIXME', 'Fixme', 'fixme' }, 'MiniHipatternsFixme'),
      hack = words({ 'HACK', 'Hack', 'hack' }, 'MiniHipatternsHack'),
      todo = words({ 'TODO', 'Todo', 'todo' }, 'MiniHipatternsTodo'),
      note = words({ 'NOTE', 'Note', 'note' }, 'MiniHipatternsNote'),
      hex_color = hipatterns.gen_highlighter.hex_color(),
    },
  })
end)
