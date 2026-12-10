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
    options.programs.gaming = {
      enable = mkEnableOption "Enables gaming module";
    };

    imports = [inputs.vice.nixosModules.default];

    config = mkIf config.programs.gaming.enable {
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
