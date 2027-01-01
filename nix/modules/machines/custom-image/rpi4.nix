{
  inputs,
  config,
  lib,
  ...
}: let
  inherit (config.flake.params."vm-btrfs") user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines."rpi4-image" = {
          system = "aarch64-linux";
          version = "27.05";
  };

  flake.modules.nixos."rpi4-image" = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        btrfs
        server
        graphics
        pkgs-vm
      ]
      ++ [
        "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64.nix"
        inputs.nixos-hardware.nixosModules.raspberry-pi-4
        ({lib, ...}:{
                boot.supportedFilesystems.zfs = lib.mkForce false;
                hardware.raspberry-pi.firmware.uboot.enable = true;
        })
      ];
  };

  flake.modules.nixos."machine_rpi4-image" = let
    # auto generate modules
    cfgParams = {
      "network-${hostname}" = config.flake.genNetwork.network {hostname = hostname;};
      "${user}" = config.flake.genUsers.user {
        username = user;
        rootHash = hash1;
        userHash = hash2;
      };
      "home-manager-${hostname}" = config.flake.genHomeManager.manager {
        userHomeManager = user;
        hostHomeManager = hostname;
        fullHome = true;
        versionHome = config.nixosMachines."rpi4-image".version;
      };

      "boot-regular-${user}" = config.flake.bootRegular.normal {
        username = user;
        sshAuth = sshauth;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-vm-btrfs-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        rpi4-image
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."rpi4-image".version}";
    nixpkgs.hostPlatform = lib.mkDefault "aarch64-linux";
  };
}
