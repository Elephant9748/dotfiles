{
  inputs,
  config,
  lib,
  ...
}: let
  inherit (config.flake.params.nixiso) user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines.nixiso = {};

  flake.modules.nixos.nixiso = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        desktop
      ]
      ++ [
        (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
        {
          networking.hostName = hostname;
        }
      ];
  };

  flake.modules.nixos."machine_nixiso" = let
    # auto generate modules
    cfgParams = {
      "${user}" = config.flake.genUsers.user {
        username = user;
        rootHash = hash1;
        userHash = hash2;
      };
      "home-manager-${hostname}" = config.flake.genHomeManager.manager {
        userHomeManager = user;
        hostHomeManager = hostname;
        fullHome = true;
        versionHome = config.nixosMachines.nixiso.version;
      };

      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        nixiso
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines.nixiso.version}";
    nixpkgs.buildPlatform = lib.mkDefault "x86_64-linux";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
