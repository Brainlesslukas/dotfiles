{
  flake.modules.nixos.default = {
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    options.mods.server.immich = {
      enable = lib.mkEnableOption "Immich";
    };

    config = lib.mkIf config.mods.server.immich.enable {
      services.immich = {
        enable = true;
        port = 2000;
        host = "0.0.0.0";
        openFirewall = true;
        mediaLocation = "/mnt/storage/immich"; # save images directly on NAS
      };
    };
  };
}
