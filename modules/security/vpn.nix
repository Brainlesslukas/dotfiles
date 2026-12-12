{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.security.vpn = {
      enable = lib.mkEnableOption "vpn client";
    };

    config = lib.mkIf config.mods.security.vpn.enable {
      environment.systemPackages = [
        pkgs.proton-vpn
      ];
    };
  };
}
