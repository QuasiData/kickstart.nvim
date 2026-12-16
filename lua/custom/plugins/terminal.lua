return {
  'akinsho/toggleterm.nvim',
  version = '*',

  opts = {
    open_mapping = [[<C-\>]],
    direction = 'float',
    float_opts = {
      border = 'rounded',
    },
  },

  config = function(_, opts)
    require('toggleterm').setup(opts)

    local Terminal = require('toggleterm.terminal').Terminal

    local lazygit = Terminal:new {
      cmd = 'lazygit',
      direction = 'float',
      hidden = true,
      close_on_exit = true,
    }

    vim.keymap.set('n', '<leader>gg', function() lazygit:toggle() end, { desc = 'Toggle LazyGit' })
  end,
}
