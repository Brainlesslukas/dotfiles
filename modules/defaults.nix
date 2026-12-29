{
  flake.modules.nixos.default = {lib, ...}: {
    mods = {
      apps = {
        gaming.enable = lib.mkDefault true;
        media.enable = lib.mkDefault true;
        emulators.enable = lib.mkDefault true;
        development.enable = lib.mkDefault true;
        creativity.enable = lib.mkDefault true;
        communication.enable = lib.mkDefault true;
        ai.enable = lib.mkDefault true;
        productivity.enable = lib.mkDefault true;
        terminal.enable = lib.mkDefault true;
      };

      desktop = {
        flameshot.enable = lib.mkDefault true;
        hypr.enable = lib.mkDefault true;
        ly.enable = lib.mkDefault true;
        noctalia.enable = lib.mkDefault true;
        stylix.enable = lib.mkDefault true;
        vicinae.enable = lib.mkDefault true;
        xdg.enable = lib.mkDefault true;
      };

      services = {
        gnome.enable = lib.mkDefault true;
        power-profiles.enable = lib.mkDefault true;
        upower.enable = lib.mkDefault true;
        rgb.enable = lib.mkDefault true;
        ssh.enable = lib.mkDefault true;
      };

      server = {
        knot.enable = lib.mkDefault false;
        immich.enable = lib.mkDefault false;
        vaultwarden.enable = lib.mkDefault false;
        minecraft.enable = lib.mkDefault false;
        nextcloud.enable = lib.mkDefault false;
        ddns.enable = lib.mkDefault false;
        adguard.enable = lib.mkDefault false;
        authentik.enable = lib.mkDefault false;
        storage.enable = lib.mkDefault false;
        proxy.enable = lib.mkDefault false;
        grafana.enable = lib.mkDefault false;
        prometheus.enable = lib.mkDefault false;
        web.portfolio.enable = lib.mkDefault false;
      };

      security = {
        encryption.enable = lib.mkDefault true;
        vpn.enable = lib.mkDefault true;
        sops.enable = lib.mkDefault true;
      };
    };
  };
}
