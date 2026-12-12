{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.modulesAppCommunicationTeamspeak = {
    pkgs,
    lib,
    config,
    ...
  }: {
    config = lib.mkIf config.mods.apps.communication.enable {
      nixpkgs.config.allowUnfree = true;
      environment.systemPackages = with pkgs; [
        teamspeak6-client
      ];
    };
  };
}
