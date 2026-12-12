{
  flake.modules.nixos.default = {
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
