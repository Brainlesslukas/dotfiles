{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppProductivity = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
    inherit (lib) mkEnableOption mkIf;
  in {
    imports = [
      inputs.home-manager.nixosModules.home-manager
      inputs.ctrlpad-desktop.nixosModules.default
      inputs.handy.nixosModules.default
    ];

    options.mods.apps.productivity = {
      enable = lib.mkEnableOption "Emulators profile";
    };

    config = mkIf config.mods.apps.productivity.enable {
      programs.ctrlpad-desktop.enable = true;
      environment.systemPackages = with pkgs; [
        handy
        obsidian
        onlyoffice-desktopeditors
        thunderbird
      ];
    };
  };
}
