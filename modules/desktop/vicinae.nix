{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [inputs.home-manager.nixosModules.home-manager];

    options.mods.desktop.vicinae = {
      enable = lib.mkEnableOption "vicinae app launcher";
    };

    config = lib.mkIf config.mods.desktop.vicinae.enable {
      home-manager.users.${userName} = {
        programs.vicinae = {
          enable = true;
          systemd = {
            enable = true;
            autoStart = true;
          };
          settings = {
            search_files_in_root = false;
          };
          extensions = with inputs.vicinae-extensions.packages.${pkgs.stdenv.hostPlatform.system}; [
            nix
          ];
        };

        xdg.configFile."vicinae/settings.json".force = true;

        xdg.dataFile = {
          "vicinae/scripts/steam/counter-strike-2.sh" = {
            executable = true;
            text = ''
                          #!/usr/bin/env bash
                          # @vicinae.schemaVersion 1
                          # @vicinae.title Counter Strike 2 
                          # @vicinae.mode silent
                          # @vicinae.keywords ["steam", "game", "cs"]
              ${pkgs.xdg-utils}/bin/xdg-open "steam://rungameid/730"
            '';
          };
        };
      };
    };
  };
}
