{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.apps.browsing.chromium = {
      enable = lib.mkEnableOption "Enable Chromium Browser";
    };

    config = lib.mkIf config.mods.apps.browsing.chromium.enable {
      environment.systemPackages = with pkgs; [
        chromium
      ];
    };
  };
}
