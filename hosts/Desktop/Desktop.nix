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
    console.keyMap = "de";
    time.timeZone = "Europe/Berlin";

    i18n.defaultLocale = "en_US.UTF-8";
    i18n.extraLocaleSettings = {
      LC_ADDRESS = "de_DE.UTF-8";
      LC_IDENTIFICATION = "de_DE.UTF-8";
      LC_MEASUREMENT = "de_DE.UTF-8";
      LC_MONETARY = "de_DE.UTF-8";
      LC_NAME = "de_DE.UTF-8";
      LC_NUMERIC = "de_DE.UTF-8";
      LC_PAPER = "de_DE.UTF-8";
      LC_TELEPHONE = "de_DE.UTF-8";
      LC_TIME = "de_DE.UTF-8";
    };

    services.xserver.xkb = {
      layout = "de";
      variant = "";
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
      desktop = {
        flameshot.enable = true;
        hypr.enable = true;
        ly.enable = true;
        noctalia.enable = true;
        stylix.enable = true;
        vicinae.enable = true;
        xdg.enable = true;
      };
      services = {
        gnome.enable = true;
        power-profiles.enable = true;
        upower.enable = true;
        rgb.enable = true;
      };
      security = {
        vpn.enable = true;
        encryption.enable = true;
      };
    };
  };
}
