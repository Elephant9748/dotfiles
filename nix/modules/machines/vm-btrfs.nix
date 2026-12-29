{
  config,
  lib,
  ...
}: let
  inherit (config.flake.params."vm-btrfs") user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines."vm-btrfs" = {};

  flake.modules.nixos."vm-btrfs" = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        btrfs
        # server
        sched-ext_bpfland
        desktop
        graphics
        pkgs-vm
      ]
      ++ [(modulesPath + "/profiles/qemu-guest.nix")];
  };

  flake.modules.nixos."machine_vm-btrfs" = let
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
        versionHome = config.nixosMachines."vm-btrfs".version;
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
        vm-btrfs
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."vm-btrfs".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
