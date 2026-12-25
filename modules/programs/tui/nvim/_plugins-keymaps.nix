_:
let
  tel = key: cmd: desc: {
    mode = "n";
    inherit key desc;
    action = "<cmd>Telescope ${cmd}<cr>";
    silent = true;
  };
  cmd = key: action: desc: {
    mode = "n";
    inherit key desc action;
    silent = true;
  };
in
{
  vim.keymaps = [
    # Telescope: files and search
    (tel "<leader><leader>" "find_files" "Telescope find files")
    (tel "<leader>ff" "find_files hidden=true" "Telescope find all files")
    (tel "<leader>lg" "live_grep" "Telescope live grep")
    (tel "<leader>fb" "buffers" "Telescope buffers")
    (tel "<leader>ht" "help_tags" "Telescope help tags")

    # Telescope: git
    (tel "<leader>gc" "git_commits" "Telescope git commits")
    (tel "<leader>gf" "git_files" "Telescope git files")
    (tel "<leader>gb" "git_branches" "Telescope git branches")
    (tel "<leader>gs" "git_status" "Telescope git status")

    # Telescope: LSP and themes
    (tel "<leader>sd" "diagnostics" "Telescope open diagnostics")
    (tel "<leader>cs" "colorscheme" "Telescope open colorscheme")

    # Overseer
    (cmd "<leader>tr" "<cmd>OverseerRun<cr>" "Run a project task")
    (cmd "<leader>ts" "<cmd>OverseerShell<cr>" "Run a shell command as a task")
    (cmd "<leader>tt" "<cmd>OverseerToggle<cr>" "Toggle task list")

    # Other plugins
    (cmd "<leader>gl" "<cmd>LazyGit<cr>" "LazyGit")
    (cmd "\\" "<cmd>Oil<cr>" "Oil file explorer")
    (cmd "<leader>z" "<cmd>NoNeckPain<cr>" "Toggle centred layout")
    (cmd "<leader>fa" "<cmd>lua require('conform').format({})<cr>" "Format buffer")
  ];
}
