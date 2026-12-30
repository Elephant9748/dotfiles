{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    formatter = inputs.alejandra.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}
