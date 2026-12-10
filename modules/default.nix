{self, ...}: {
  flake.nixosModules.modules = {
    imports = [
      self.nixosModules.modulesApp
      self.nixosModules.modulesDesktop
      self.nixosModules.modulesShell
      self.nixosModules.modulesSecurity
      self.nixosModules.modulesSystem
    ];
  };
}
