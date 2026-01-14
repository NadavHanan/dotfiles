return {
  "echasnovski/mini.nvim",
  version = false,
  config = function()
    require("mini.statusline").setup({ use_icons = true })
    require("mini.indentscope").setup({ draw = { animation = require('mini.indentscope').gen_animation.none(), }, })
    require("mini.animate").setup({ cursor = { enable = false } })
    -- make indent more transparent
    local comment_hl = vim.api.nvim_get_hl(0, { name = 'Comment' })
    vim.api.nvim_set_hl(0, 'MiniIndentscopeSymbol', {
      fg = comment_hl.fg,
      blend = 50
    })
    -- editing tools
    require("mini.ai").setup()        --b q f l n
    require("mini.comment").setup()   --gc gcc
    --require("mini.surround").setup() --sa sd
    -- starter
    local starter = require('mini.starter')
    starter.setup({
      items = {
        {
          name = "Open oil",
          action = "Oil",
          section = "Builtin actions"
        },
        {
          name = "Find file",
          action = require('telescope.builtin').find_files,
          section = "Builtin actions"
        },
        starter.sections.builtin_actions(),
        starter.sections.recent_files(4, true),
      },
      header = "",
      footer = "",
      content_hooks = {
        starter.gen_hook.adding_bullet("· ", true),
        starter.gen_hook.aligning("center", "center"),
      }
    })
  end,
}
