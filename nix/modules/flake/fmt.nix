{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    formatter = inputs.alejandra.packages.${pkgs.system}.default;
  };
}
