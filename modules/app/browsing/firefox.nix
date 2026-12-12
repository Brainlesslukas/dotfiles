{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.apps.browsing.firefox = {
      enable = lib.mkEnableOption "Enable Firefox Browser";
    };

    config = lib.mkIf config.mods.apps.browsing.firefox.enable {
      environment.systemPackages = with pkgs; [
        firefox
      ];
    };
  };
}
