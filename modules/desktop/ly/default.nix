{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesDesktopLy = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    options.mods.desktop.ly = {
      enable = lib.mkEnableOption "ly display-manager";
    };

    config = lib.mkIf config.mods.desktop.ly.enable {
      services.displayManager.ly = {
        enable = true;
        settings = {
          defaultUser = userName;
          bigclock = "en";
          save = true;
        };
      };
    };
  };
}
