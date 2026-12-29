{
  config,
  lib,
  ...
}: let
  inherit (config.flake.params.vm) user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>
  # flake/host-config.nix
  nixosMachines."vm" = {};

  flake.modules.nixos.vm = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        ext4
        server
        sched-ext_rusty
        graphics
        pkgs-vm
      ]
      ++ [(modulesPath + "/profiles/qemu-guest.nix")];
  };

  flake.modules.nixos."machine_vm" = {modulesPath, ...}: let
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
        fullHome = false;
        versionHome = config.nixosMachines."vm".version;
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
      "services-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        vm
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines.vm.version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
