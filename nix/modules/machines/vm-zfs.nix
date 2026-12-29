{
  inputs,
  config,
  lib,
  ...
}: let
  inherit (config.flake.params."vm-zfs") user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>
  # flake/host-config.nix
  nixosMachines."vm-zfs" = {};

  flake.modules.nixos."vm-zfs" = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        zfs
        server
        sched-ext_rusty
        graphics
        pkgs-vm
      ]
      ++ [(modulesPath + "/profiles/qemu-guest.nix")];
  };

  flake.modules.nixos."machine_vm-zfs" = let
    # auto generate modules
    cfgParams = {
      "network-zfs-${hostname}" = config.flake.genNetworkZfs."network-zfs" {hostname = hostname;};
      "${user}" = config.flake.genUsers.user {
        username = user;
        rootHash = hash1;
        userHash = hash2;
      };
      "home-manager-${hostname}" = config.flake.genHomeManager.manager {
        userHomeManager = user;
        hostHomeManager = hostname;
        fullHome = false;
        versionHome = config.nixosMachines."vm-zfs".version;
      };

      "boot-zfs-${user}" = config.flake.bootZfs.zfs {
        username = user;
        sshAuth = sshauth;
        encryptNative = true;
        encryptLuks = false;
        noEncrypt = false;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-vm-zfs-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        vm-zfs
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."vm-zfs".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
