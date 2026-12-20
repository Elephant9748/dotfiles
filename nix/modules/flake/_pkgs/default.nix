# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
{
  perSystem = {pkgs, ...}: {
    packages.gnupg = pkgs.callPackage ./gnupg/24.nix {};
    packages.libgcrypt = pkgs.callPackage ./libgcrypt {};
    packages.paperpass = pkgs.callPackage ./paperpass-bin {};
  };
}
