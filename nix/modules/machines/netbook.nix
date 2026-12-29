{
  config,
  lib,
  ...
}: let
  inherit (config.flake.params.netbook) user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines.netbook = {};

  flake.modules.nixos.netbook = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        fs-netbook
        firmware
        sched-ext_bpfland
        graphics
        microcode-intel
        desktop
      ]
      ++ [(modulesPath + "/installer/scan/not-detected.nix")];
  };

  flake.modules.nixos."machine_netbook" = let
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
        versionHome = config.nixosMachines.netbook.version;
      };

      "boot-netbook-${hostname}" = config.flake.bootNetbook.netbook {
        hostNetbook = hostname;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-netbook-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        netbook
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."netbook".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
