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
      desktop = {
        flameshot.enable = true;
        hypr.enable = true;
        ly.enable = true;
        noctalia.enable = true;
        stylix.enable = true;
        vicinae.enable = true;
        xdg.enable = true;
      };
      security = {
        vpn.enable = true;
        encryption.enable = true;
      };
    };
  };
}
