{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];

    options.mods.server.opencloud = {
      enable = lib.mkEnableOption "Opencloud";
    };

    config = lib.mkIf config.mods.server.opencloud.enable {
      sops.secrets."opencloud/admin_pass" = {
        sopsFile = ../../secrets/opencloud.yaml;
      };

      sops.templates."opencloud.env" = {
        content = ''
          IDM_ADMIN_PASSWORD=${config.sops.placeholder."opencloud/admin_pass"}
        ''; # THIS IS ONLY FOR THE FIRST LAUNCH
        owner = "opencloud";
        group = "opencloud";
        mode = "0400";
      };

      services.opencloud = {
        enable = true;
        package = pkgs.opencloud-production;
        url = "https://192.168.178.196:9000";
        address = "0.0.0.0";
        port = 9000;
        environment = {
          PROXY_TLS = "true";
        };
        environmentFile = config.sops.templates."opencloud.env".path;
      };
      networking.firewall.allowedTCPPorts = [9000];
    };
  };
}
