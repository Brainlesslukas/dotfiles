{
  flake.modules.nixos.default = {
    lib,
    config,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.services.power-profiles = {
      enable = lib.mkEnableOption "Enable SSH connection";
    };

    config = lib.mkIf config.mods.services.power-profiles.enable {
      services.power-profiles-daemon.enable = true;
    };
  };
}
