return {
  'rmagatti/auto-session',
  lazy = false,
  cmd = {
    "AutoSession",
  },
  keys = {
    { '<leader>ww', '<cmd>AutoSession restore<CR>', desc = 'Restore session' },
    { '<leader>wp', '<cmd>AutoSession save<CR>', desc = 'Persist session' },
    { '<leader>wf', '<cmd>AutoSession search<CR>', desc = 'Search sessions' },
  },
  opts = {
    auto_create = false,
    auto_restore = false,
    auto_restore_last_session = false,
  },
  config = function (_, opts)
    vim.o.sessionoptions="blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
    require("auto-session").setup(opts)
  end
}
