{
  flake.modules.nixos.default = {
    pkgs,
    lib,
    config,
    ...
  }: {
    options.mods.apps.browsing.tor = {
      enable = lib.mkEnableOption "Enable Tor Browser";
    };

    config = lib.mkIf config.mods.apps.browsing.tor.enable {
      environment.systemPackages = with pkgs; [
        tor-browser
      ];

      services.tor = {
        enable = true;
        client = {
          enable = true;
        };
      };
    };
  };
}
