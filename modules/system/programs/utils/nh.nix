{self, ...}: {
  flake.modules.nixos.default = {pkgs, ...}: {
    programs.nh = {
      enable = true;
    };
  };
}
