{
  self,
  inputs,
  ...
}: {
  flake.modules.nixos."host/Desktop" = {
    config,
    pkgs,
    ...
  }: {
    userOptions = {
      hostName = "Desktop";
      userName = "lukas";
      location = "Stuttgart, DE";
      browser = "zen";
    };

    mods = {
      apps = {
        browsing = {
          zen.enable = true;
          firefox.enable = true;
        };
        gaming.enable = true;
        media.enable = true;
        emulators.enable = true;
        development.enable = true;
        creativity.enable = true;
        communication.enable = true;
        ai.enable = true;
        productivity.enable = true;
        terminal.enable = true;
      };
      services = {
        gnome.enable = true;
        power-profiles.enable = true;
        upower.enable = true;
        rgb.enable = true;
        ssh.enable = false;
      };
      security = {
        vpn.enable = true;
        encryption.enable = true;
        sops.enable = true;
      };
      desktop = {
        flameshot.enable = true;
        hypr.enable = true;
        ly.enable = true;
        noctalia.enable = true;
        stylix.enable = true;
        vicinae.enable = true;
        xdg.enable = true;
        monitors = [
          {
            name = "HDMI-A-2";
            width = 3440;
            height = 1440;
            refreshRate = 100;
            x = 0;
            y = 0;
            bitdepth = 10;
            cm = "dcip3";
            workspaces = [
              1
              3
              4
              5
              6
              7
              8
              9
              10
            ];
            workspacePrimary = 1;
            enabled = true;
          }
        ];
      };
    };
  };
}
