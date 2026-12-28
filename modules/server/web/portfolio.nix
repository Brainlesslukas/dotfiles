{inputs, ...}: {
  flake.modules.nixos.default = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [inputs.arion.nixosModules.arion];

    options.mods.server.web.portfolio = {
      enable = lib.mkEnableOption "portfolio";
    };

    config = lib.mkIf config.mods.server.web.portfolio.enable {
      virtualisation.arion = {
        backend = "docker";
        projects = {
          "portfolio".settings.services."web".service = {
            image = "brainlesslukas/web:1.0.0";
            restart = "unless-stopped";
            ports = ["5000:80"];
          };
        };
      };
      networking.firewall.allowedTCPPorts = [5000];
    };
  };
}
