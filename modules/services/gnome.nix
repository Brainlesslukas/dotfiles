{
  flake.modules.nixos.default = {
    lib,
    config,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.services.gnome = {
      enable = mkEnableOption "gnome service";
    };

    config = mkIf config.mods.services.gnome.enable {
      services.gnome.gnome-keyring = {
        enable = true;
      };
    };
  };
}
