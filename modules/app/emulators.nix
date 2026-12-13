{
  flake.modules.nixos.default = {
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
      virtualisation.virtualbox.host.enable = true;
      users.extraGroups.vboxusers.members = [userName];
      users.users.${userName}.extraGroups = ["docker"];
    };
  };
}
