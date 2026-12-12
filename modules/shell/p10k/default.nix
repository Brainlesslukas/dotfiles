{
  flake.modules.nixos.default = {config, ...}: let
    inherit (config.userOptions) userName;
  in {
    home-manager.users.${userName} = {
      home.file."/home/${userName}/.config/zsh/.p10k.zsh" = {
        force = true;
        source = ./.p10k.zsh;
      };
    };
  };
}
