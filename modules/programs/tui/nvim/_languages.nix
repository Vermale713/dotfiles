{
  vim = {
    lsp.enable = true;
    treesitter.enable = true;

    languages = {
      nix = {
        enable = true;
        lsp.enable = true;
        format.enable = true;
      };
      markdown.enable = true;
      bash.enable = true;
    };
  };
}
