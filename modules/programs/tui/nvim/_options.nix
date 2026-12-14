{
  vim = {
    viAlias = true;
    vimAlias = true;
    clipboard = {
      enable = true;
      registers = "unnamedplus";
      providers.wl-copy.enable = true;
    };
    options = {
      autoread = true;
      exrc = true;
      foldtext = "";
      foldmethod = "expr";
      foldexpr = "v:lua.vim.lsp.foldexpr()";
      foldlevel = 99;
      foldcolumn = "auto:1";
      mousescroll = "ver:1,hor:1";
      fillchars = "eob:‿,fold: ,foldopen:▼,foldsep:⸽,foldclose:⏵";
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
