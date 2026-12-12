{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesDesktopNoctalia = {
    pkgs,
    lib,
    config,
    ...
  }: let
    inherit (config.userOptions) userName location;
  in {
    options.mods.desktop.noctalia = {
      enable = lib.mkEnableOption "noctalia shell";
    };

    config = lib.mkIf config.mods.desktop.noctalia.enable {
      home-manager.users.${userName} = {
        imports = [
          inputs.noctalia.homeModules.default
        ];

        programs.noctalia = {
          enable = true;

          settings = {
            wallpaper = {
              directory = "/home/${userName}/dotfiles/assets/wallpapers/";
            };
            theme = {
              mode = "dark";
              source = "custom";
              custom_palette = "stylix";
            };
            widget = {
              network.show_label = false;
              workspaces.show_labels = false;
              tray.drawer = true;
              volume.show_label = false;
              battery = {
                hide_when_plugged = true;
                hide_when_full = true;
              };
            };
            calendar = {
              enabled = true;
              refresh_minutes = 5;
            };
            shell = {
              avatar_path = "/home/${userName}/dotfiles/assets/avatar.png";
              panel = {
                shadow = false;
                launcher_placement = "floating";
                clipboard_placement = "floating";
                control_center_placement = "floating";
                wallpaper_placement = "floating";
                session_placement = "floating";
                polkit_placement = "floating";
              };
            };
            location = {
              address = location;
              auto_locate = false;
            };
            plugins = {
              enabled = ["cleboost/hotspot"];
            };
            bar.default = {
              concave_edge_corners = false;
              shadow = false;
              radius = 6;
              margin_ends = 24;
              margin_edge = 20;
              padding = 16;
              widget_spacing = 12;
              thickness = 38;
              start = [
                "cleboost/hotspot:toggle"
                "session"
                "sysmon"
                "battery"
              ];
              center = ["workspaces"];
              end = [
                "bluetooth"
                "network"
                "volume"
                "clock"
                "tray"
                "notifications"
              ];
            };
            idle.behavior = {
              screen-off = {
                timeout = 400;
                action = "screen_off";
              };
            };
          };
        };
      };
    };
  };
}
