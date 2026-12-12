{
  flake.modules.nixos.default = {
    pkgs,
    config,
    lib,
    ...
  }: let
    inherit (lib) mkEnableOption mkIf;
  in {
    options.mods.apps.ai = {
      enable = lib.mkEnableOption "AI profile";
    };

    config = mkIf config.mods.apps.ai.enable {
      environment.systemPackages = with pkgs; [
        claude-code
        llama-cpp-vulkan
        mistral-vibe
      ];
    };
  };
}
