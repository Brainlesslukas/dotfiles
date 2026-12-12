{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesDesktopHypr = {
    pkgs,
    lib,
    config,
    ...
  }: {
    imports = [
      self.nixosModules.modulesDesktopHyprHyprland
      self.nixosModules.modulesDesktopHyprMonitors
    ];
    options.mods.desktop.hypr = {
      enable = lib.mkEnableOption "Hyprland WM";
    };

    config = lib.mkIf config.mods.desktop.hypr.enable {
      programs.hyprland.enable = true;
    };
  };
}
