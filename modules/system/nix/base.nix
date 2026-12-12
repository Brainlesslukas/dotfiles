{inputs, ...}: {
  flake.modules.nixos.default = {
    pkgs,
    config,
    ...
  }: let
    inherit (config.userOptions) userName;
  in {
    imports = [inputs.home-manager.nixosModules.home-manager];

    home-manager.users.${userName} = {
      home.stateVersion = "24.11";
    };

    system = {
      autoUpgrade = {
        enable = true;
        flake = "/home/${userName}/dotfiles";
        flags = ["-L"];
        dates = "weekly";
        upgrade = true;
      };
      stateVersion = "25.11";
      systemBuilderCommands = ''
        ln -sv ${pkgs.path} $out/nixpkgs
      '';
    };

    nix = {
      package = pkgs.nixVersions.latest;
      nixPath = ["nixpkgs=/run/current-system/nixpkgs/"];
    };

    programs = {
      nh = {
        enable = true;
        flake = "/home/${userName}/dotfiles";
      };
      direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
      nix-ld.enable = true;
    };
  };
}
