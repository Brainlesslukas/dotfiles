{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppEmulators = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.apps.emulators = {
      enable = lib.mkEnableOption "Emulators profile";
    };

    config = mkIf config.mods.apps.emulators.enable {
      virtualisation.docker.enable = true;
      environment.systemPackages = [
        pkgs.virtualbox
      ];
      users.users.${userName}.extraGroups = ["docker"];
    };
  };
}
