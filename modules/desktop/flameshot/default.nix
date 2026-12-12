{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesDesktopFlameshot = {
    pkgs,
    lib,
    config,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [inputs.home-manager.nixosModules.home-manager];

    options.mods.desktop.flameshot = {
      enable = lib.mkEnableOption "flameshot tool";
    };

    config = lib.mkIf config.mods.desktop.flameshot.enable {
      home-manager.users.${userName} = {
        services.flameshot = {
          enable = true;
        };
      };
    };
  };
}
