{
  flake.modules.nixos."nixpkgs-config" = {
    pkgs,
    lib,
    ...
  }: {
    # allow this until libguestfs fix
    nixpkgs.config = {
      problems.handlers.libguestfs.broken = "warn";
      permittedInsecurePackages = [
        "qutebrowser-3.7.0"
      ];
    };
    nixpkgs.config.allowUnfreePredicate = pkg:
      builtins.elem (lib.getName pkg) [
        "steam"
        "steam-original"
        "steam-unwrapped"
        "steam-run"
      ];
  };
}
