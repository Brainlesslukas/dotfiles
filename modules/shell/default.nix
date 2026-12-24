{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    config,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [
      inputs.home-manager.nixosModules.home-manager
    ];
    environment.systemPackages = with pkgs; [
      bat
      zoxide
      unzip
      statix
      eza
      gcc
      wtype
      wl-clipboard
      alejandra
    ];

    home-manager.users.${userName} = {
      programs.git = {
        enable = true;
        settings = {
          push.autoSetupRemote = true;
          user = {
            name = "brainlesslukas";
            email = "hello@brainlesslukas.com";
          };
        };
      };

      programs.ssh = {
        enable = true;
        extraConfig = ''
          Host server-dev
          SetEnv TERM=xterm-256color
          Hostname 192.168.178.196 
          Port 22
          User user
        '';
      };
    };
  };
}
