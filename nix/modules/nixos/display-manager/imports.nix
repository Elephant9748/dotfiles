{config, ...}: {
  flake.modules.nixos."display-manager" = {
    imports = with config.flake.modules.nixos; [
      ly
      # sddm
    ];
  };
}
