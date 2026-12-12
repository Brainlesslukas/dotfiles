{
  flake.modules.nixos.default = {
    config,
    pkgs,
    ...
  }: {
    programs.neovim = {
      enable = true;
    };
  };
}
