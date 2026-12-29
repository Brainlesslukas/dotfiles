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
    options.mods.server.proxy = {
      enable = lib.mkEnableOption "proxy";
    };

    config = lib.mkIf config.mods.server.proxy.enable {
      networking.firewall.allowedTCPPorts = [80 443];

      services.caddy = {
        enable = true;
        virtualHosts = {
          "https://haible.net".extraConfig = ''
            reverse_proxy 127.0.0.1:9000
          '';
          "http://haible.net".extraConfig = ''
            redir https://{host}{uri} permanent
          '';

          "https://knot.brainlesslukas.com".extraConfig = ''
            reverse_proxy 127.0.0.1:5555
          '';
          "http://knot.brainlesslukas.com".extraConfig = ''
            redir https://{host}{uri} permanent
          '';

          "https://grafana.brainlesslukas.com".extraConfig = ''
            reverse_proxy 127.0.0.1:6000
          '';
          "http://grafana.brainlesslukas.com".extraConfig = ''
            redir https://{host}{uri} permanent
          '';

          "https://im.brainlesslukas.com".extraConfig = ''
            reverse_proxy 127.0.0.1:2000
          '';
          "http://im.brainlesslukas.com".extraConfig = ''
            redir https://{host}{uri} permanent
          '';
        };
      };
    };
  };
}
