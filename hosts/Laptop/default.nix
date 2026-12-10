{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.Laptop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.LaptopHardwareConfig
      self.nixosModules.modules
      self.nixosModules.hostsCommon
      self.nixosModules.usersLukas
      self.nixosModules.hostsLaptopModules
    ];
  };
}
