{
  flake.modules.nixos.default = {
    lib,
    config,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.services.power-profiles = {
      enable = lib.mkEnableOption "power profile";
    };

    config = mkIf config.mods.services.power-profiles.enable {
      services.power-profiles-daemon.enable = true;
    };
  };
}
