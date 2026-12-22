{
  config,
  lib,
  ...
}: let
  inherit (config.flake.params.pc) user hostname sshauth hash1 hash2;
in {
  # this for paramter or attrs that share accross modules.<name>
  # flake/host-config.nix
  nixosMachines.pc = {version = "27.05";};

  flake.modules.nixos.pc = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        fs-pc
        firmware
        graphics
        nvidia-gpu
        intel-gpu
        microcode-intel
        nixpkgs-allowUnfree
        desktop
        steam
      ]
      ++ [(modulesPath + "/installer/scan/not-detected.nix")];
  };

  flake.modules.nixos."machine_pc" = let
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
        versionHome = config.nixosMachines."pc".version;
      };

      "boot-pc-${hostname}" = config.flake.bootPc.pc {
        hostPc = hostname;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-pc-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        pc
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines.pc.version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
