{self, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    config,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    programs.nh = {
      enable = true;
      flake = "/home/${userName}/dotfiles";
    };
  };
}
