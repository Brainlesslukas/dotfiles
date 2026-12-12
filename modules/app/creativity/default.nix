{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppCreativity = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.apps.creativity = {
      enable = lib.mkEnableOption "Creativity profile";
    };

    config = mkIf config.mods.apps.creativity.enable {
      environment.systemPackages = with pkgs; [
        blender
        kicad
      ];
    };
  };
}
