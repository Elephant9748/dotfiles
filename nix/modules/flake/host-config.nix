{
  inputs,
  lib,
  config,
  ...
}: let
  inherit (lib) types mkOption;
in {
  # nixos configurations
  options = {
    nixosMachines = let
      nixosMachineType = types.submodule {
        options = {
          system = mkOption {
            type = types.str;
            default = "x86_64-linux";
          };
          version = mkOption {
            type = types.str;
            default = "27.05";
          };
        };
      };
    in
      mkOption {
        type = types.attrsOf nixosMachineType;
      };
  };

  config = {
    flake.nixosConfigurations = let
      mkMachine = machine: options:
        inputs.nixpkgs.lib.nixosSystem {
          inherit (options) system;
          specialArgs.inputs = inputs;
          modules = [
            # naming nixos modules based on each host machine
            (config.flake.modules.nixos."machine_${machine}" or {})
          ];
        };
    in
      lib.mapAttrs mkMachine config.nixosMachines;
  };
}
