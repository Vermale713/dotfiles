{
  vim = {
    options = {
      clipboard = {
        enable = true;
        registers = [ "unnamedplus" ];
      };
      autoread = true;
      exrc = true;
      foldtext = "";
      foldmethod = "expr";
      foldexpr = "v:lua.vim.lsp.foldexpr()";
      foldlevel = 99;
      termguicolors = true;
      number = true;
      relativenumber = true;
      wrap = false;
      expandtab = true;
      smarttab = true;
      shiftwidth = 4;
      tabstop = 4;
      signcolumn = "yes";
    };
  };
}
