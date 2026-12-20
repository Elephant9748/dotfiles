{
  config,
  lib,
  ...
}: let
  user = "rigel";
  hostname = "rigel-pc";
  sshauth = [
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAoW82NNPw8Mu0i2WutHOoEuJnciK1b1PyBcdTDTYXEbF8frtzBueeSRHKs1zcx6W/G35CrjSSLN1RN5Sg8Q2PbBEA/5QFVH3vTVgv9tGBHBuUGHW1eh4EYC45LrD5AOdnXhGTt2NccGGsrqjHlpDd9REgchb2ebza+wgKZWLVL6KnFC+TdJuRG8velcGl4Gw+E1xRETkPK6Z/shtF7zaTTN8em088R8SzFBJEpFSkpWTwbS/8IuDd5C8bsWGfwhHRr8nlOb+hyVU4O7fhGq0luTDR5YRRa/YZ5yW9QmlKbdfhWppoXTiSUWhFB60HYP71Ip0d9OaLuk1ivjFjZ5ebAVR7ppwG5tooaOzuzIVgOjEEFWbI/FZkEvbD7fSlE3mynB7CEN81IQgq90lMLF3C6njrNnbxGhr+h7HLSe/DKEiQUxL3s58yT3k/6fsbWkZrLvXmUHwyHHb/K/IaitJuzh3ldYPPucCBO8qkUOrymqFvbJFMcEEIkJ7djAx+aHXOW0A4+zV5rqOkHGJcdUOI+ENk92PT6c0BLK/HiQ4iFlLoYHhqCAD0ncwURlfod0X0yxt+mrYwiIqhPzPcjtBjDsF74V9xTFXRa/jGK8ldq+sjMzFmsBjXKCty2kS1zigGE3JY3zky/Ii2nshvfSlaH7lq1W1TW5iIyowH3ug5AHJt8ZyZRHQwoxQ6T5dkbU7akH1bkQmYo7bLTtvT10ceAUtk5fpbHnALWmsjEOCUTQ0pGxdGb6sgUz0+xONWqrriX02lF2S6wF58nowMCsUR0ZRW8HuxZRk4VpuDW8O2xchAwBnd7NYTbpA4/23qyQH/bxGFPbhVOJnSGKBBCC3No6QvsxrYtaY8cppvuz7iu2wOoqdwhIdQWQusOJ0s6b9pl/Urn9vugZmM6oJ9TQhkWlmd8Xmi9eXH3J2Hgqr8MpqwO12NEbyu7gywnT9G4JqG/ifpr7jqAo66zS/wopm1pQ+4MC6rG8Xdb4gQnhL3w2IMqE/MC8CH0X47joumQfYmK626hbRYa2IA4UoBQ1m3pW6q+WaKI1XWJnc56+4psRAUAoSiQPEpZnud8PMjgPmMiQmMXY9p5/TOa1tOB/A1PrKsdK5TfthvuW1YI97N+MgE96ELHPPrz8iDmrX7qYXnnhQTaZLc13Uw3SzmGxjQUdXgPsQvJ4FF2h4nJkPAEcFGUwNfjl1S1mCQGs3LnulfuZR7sX9sO18smdKeHeOI0U72PtXxgcR78wpqKzgz5cFN+22C8DuY63j0hMx0/5H+dqd/CIp4FogCfaIIz9ASi+8ng7utEG3Xp++JNm2gPBtYqtXSJHuzbK9RyTzkKemHUXOGiAvuMSa1iPmVRYYpZIc3cUBc2pI0obuLbQ3GInuon7bSior4qRNFj+LIVrxDD6cDgqqLiTWUCpGtXLe5UKZjzMNkRouqgLFiWv1qZnJjeZ3zhjxI6VxeHZcTgGlliV/gK0FoUy+nVerpXiEd7PSbj9Ae8EL92i3xgtcrZVmiv1C4EIYf4eWpE3ubXKfCzJ/AVKleZzRJV9aFvnyokp1wTM0PglRkXxo/ikp8mUth6DcsFK7TYrJuy0c0MJ0C+6oXEY8IukvXMM8fk36hZqAADb6yNnOC1mkekSlJWNPkrdinZJuWtIBSnjfOh23XVQXYCbZeJL/0pyCEmkF+rL+bLlcgPGcChDgByHJ09bR6mo2MgWC8eHoYdCuKsrt7PRucLih42I8PChhNpQLFtMBntYrlO8mE5wZ3NNm3MgymnkMLOPERpGz1gc7DJ1Px pc.nix
"
  ];
  hash1 = "$6$OTInGsyHpymBv5ln$Cn1tdtupZ4.tzAhPQBPzjWgQ0TkMICE7jgpJDA6r6pToMCf7/VklpTLhfzFJF1tZn53/8kRLliLDH3a/2lGL.1";
  hash2 = "$6$OTInGsyHpymBv5ln$Cn1tdtupZ4.tzAhPQBPzjWgQ0TkMICE7jgpJDA6r6pToMCf7/VklpTLhfzFJF1tZn53/8kRLliLDH3a/2lGL.1";
in {
  # this for paramter or attrs that share accross modules.<name>
  # flake/host-config.nix
  nixosMachines.pc = {version = "27.05";};

  flake.modules.nixos.pc = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        fs-pc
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
