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
        virtualHosts."http://test.example.org".extraConfig = ''
          reverse_proxy http://192.168.178.196:5000
        '';
      };
    };
  };
}
