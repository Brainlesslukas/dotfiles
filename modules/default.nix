{self, ...}: {
  flake.nixosModules.modules = {lib, ...}: {
    imports = [
      self.nixosModules.modulesApp
      self.nixosModules.modulesDesktop
      self.nixosModules.modulesShell
      self.nixosModules.modulesSecurity
      self.nixosModules.modulesSystem
    ];

    mods = {
      apps = {
        gaming.enable = lib.mkDefault true;
      };
    };
  };
}
