{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.desktop.hypr = {
      enable = lib.mkEnableOption "Hyprland WM";
    };

    config = lib.mkIf config.mods.desktop.hypr.enable {
      programs.hyprland.enable = true;
    };
  };
}
