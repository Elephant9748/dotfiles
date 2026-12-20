topLevel @ {
  inputs,
  config,
  lib,
  ...
}: {
  config.flake.genHomeManager.manager = {
    userHomeManager,
    hostHomeManager,
    fullHome,
    versionHome,
  }: {
    flake.modules.nixos."home-manager-${hostHomeManager}" = {
      imports = [inputs.home-manager.nixosModules.home-manager];

      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = {
          inherit inputs;
        };
        users.${userHomeManager} = {
          home.username = userHomeManager;
          home.homeDirectory = "/home/${userHomeManager}";
          home.stateVersion = "${versionHome}";

          imports = [
            (
              if fullHome
              then config.flake.modules.homeManager.full
              else if hostHomeManager == "rigel-pc"
              then config.flake.modules.homeManager.pc
              else if hostHomeManager == "Lyra-Aurigae"
              then config.flake.modules.homeManager.netbook
              else config.flake.modules.homeManager.minimal
            )
          ];
        };
      };
    };
  };
}
