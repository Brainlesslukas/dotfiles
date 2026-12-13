{
  self,
  inputs,
  ...
}: {
  flake.modules.nixos."host/Laptop" = {
    config,
    pkgs,
    ...
  }: {
    userOptions = {
      hostName = "Laptop";
      userName = "lukas";
      location = "Stuttgart, DE";
      browser = "zen";
    };

    mods = {
      apps = {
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
      security = {
        vpn.enable = true;
        encryption.enable = true;
      };
      services = {
        rgb.enable = false;
        ssh.enable = false;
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
