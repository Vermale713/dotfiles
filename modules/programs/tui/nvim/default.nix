{ ... }: {
  flake.modules.nixos.nvim = {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
    };
  };
}
