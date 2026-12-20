{config, ...}: {
  flake.modules.nixos.compositor = {
    imports = with config.flake.modules.nixos; [
      cosmic
    ];
  };
}
