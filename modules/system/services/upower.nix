{
  flake.modules.nixos.default = {
    lib,
    config,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.services.upower = {
      enable = lib.mkEnableOption "upower";
    };

    config = lib.mkIf config.mods.services.upower.enable {
      services.upower.enable = true;
    };
  };
}
