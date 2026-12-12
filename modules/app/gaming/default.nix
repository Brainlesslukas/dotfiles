{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppGaming = {
    config,
    lib,
    pkgs,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    imports = [inputs.vice.nixosModules.default];

    options.mods.apps.gaming = {
      enable = lib.mkEnableOption "Gaming profile with gaming tools";
    };

    config = mkIf config.mods.apps.gaming.enable {
      nixpkgs.config.allowUnfree = true;

      services.vice.enable = true;

      environment.systemPackages = with pkgs; [
        lunar-client
        steam
        prismlauncher
      ];
    };
  };
}
