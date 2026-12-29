{
  self,
  inputs,
  ...
}: {
  flake.modules.nixos."host/Server" = {
    config,
    pkgs,
    ...
  }: {
    userOptions = {
      hostName = "Server";
      userName = "user";
      location = "Stuttgart, DE";
      browser = "zen";
    };

    mods = {
      apps = {
        gaming.enable = false;
        media.enable = false;
        emulators.enable = true;
        development.enable = true;
        creativity.enable = false;
        communication.enable = false;
        ai.enable = false;
        productivity.enable = false;
        terminal.enable = false;
      };
      services = {
        gnome.enable = false;
        power-profiles.enable = false;
        upower.enable = false;
        rgb.enable = false;
        ssh.enable = true;
      };
      security = {
        vpn.enable = false;
        encryption.enable = false;
      };
      server = {
        knot.enable = true;
        immich.enable = true;
        vaultwarden.enable = true;
        minecraft.enable = true;
        nextcloud.enable = true;
        ddns.enable = true;
        adguard.enable = true;
        authentik.enable = true;
        storage.enable = true;
        proxy.enable = true;
        grafana.enable = true;
        prometheus.enable = true;
        web.portfolio.enable = true;
      };
      desktop = {
        flameshot.enable = false;
        hypr.enable = false;
        ly.enable = false;
        noctalia.enable = false;
        stylix.enable = false;
        vicinae.enable = false;
        xdg.enable = false;
        monitors = [
          {
            enabled = false;
          }
        ];
      };
    };
  };
}
