return {
  {
    -- ctrl-h/j/k/l moves between splits and tmux panes (tmux side is in .tmux.conf)
    "christoomey/vim-tmux-navigator",
    cmd = { "TmuxNavigateLeft", "TmuxNavigateDown", "TmuxNavigateUp", "TmuxNavigateRight" },
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    keys = {
      { "<C-h>", "<cmd>TmuxNavigateLeft<cr>", desc = "Go to left split or pane" },
      { "<C-j>", "<cmd>TmuxNavigateDown<cr>", desc = "Go to lower split or pane" },
      { "<C-k>", "<cmd>TmuxNavigateUp<cr>", desc = "Go to upper split or pane" },
      { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to right split or pane" },
    },
  },
}
