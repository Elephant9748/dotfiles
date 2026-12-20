{
  flake.modules.nixos."nixpkgs-allowUnfree" = {
    nixpkgs.config.allowUnfree = true; # allow unfree software for all packages
  };
}
