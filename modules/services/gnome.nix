{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: {
    options.mods.services.gnome = {
      enable = lib.mkEnableOption "gnome keyring";
    };

    config = lib.mkIf config.mods.services.gnome.enable {
      services.gnome.gnome-keyring = {
        enable = true;
      };
    };
  };
}
