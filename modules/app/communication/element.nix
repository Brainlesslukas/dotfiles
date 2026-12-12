{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppCommunicationElement = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.mods.apps.communication.enable {
      # Matrix
      environment.systemPackages = with pkgs; [
        element-desktop
      ];
    };
  };
}
