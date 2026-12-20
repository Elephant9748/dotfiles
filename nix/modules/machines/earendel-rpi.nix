{
  config,
  lib,
  ...
}: let
  user = "brandon";
  hostname = "earendel";
  sshauth = [
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVA+J89fnepXDWjsLuN8zD0C1oc5V3/+/uOn5QNHSLz8yNLlFOdZQtXZuqwrhnmWJuY6bkYiJtfwOwHNiOaCzL/Lv9CrKFThMIIMVLESLWs3Hb4Z2ctXQI7W2C9swv5WV5ZXDfI0BFVvnUhEQ1TrCZjPutgQSjncK8RDXe2gXz5B9V07GOZXM/BmDouvtK7VSKNl8q99eenmjgfw+9wfz/xWUQBLtRdGhiB3ZoEEHelnbLqlwTOgj94Ftjrhbyx/9LIMyFRfGBbPXy8Y4Lm/6Qc4h54rwFPzc+mA8Q1JfWCgHIhxncHdAKgdZifu8EQknFJVTIRBM0VQQ19jb1i8m4ApvEaWcJNCdh5UOzUw5wvTuAzXdZcfG/XLC0SZDeD+2u+s8UKVS8KuSTQW6w6MXQ1cRm3TMY3qn/99ASm4VXRknimGryB2rzPbFwdOgNZbqWHfMybLyMVoIPduvXGTNqV5VK9sySoSccuZb/fmW097GsSBbT8pIrMbjdgde1p+OQtYSUJshQie2CRXoHQjIXL264SKg3JcAjwFmpXrNWml33L872ZNMl3aJNITIYe6CszBy+9VgsbOgfwkt3mR8ixKtufcZE6bSAMj2/lSTKKXwSqzpAklOYs6xJ0sDxD8hYcD3H8aYnJ7By+jAraGxS21i3bsMwfig3Xbg8B4y2neCJhF/lbSPLT9LYvdigHaAkEBEdNYCGix9vJOazKh2srduXbQQKfpwSD+RJn7gqSbP4amxamFADI3pnaaxoJyhx+GyJXLYHHPm6T4Y8tdsJz4FuDino1CEiouyswrWMjr/vwqXdXc4RM9C72/SQff+esEFDEugSXqfxP8rFvHUmvl6P6EUY2gkTGW1Z1tPfjuSfObT6/EpKKvMgE63up5a6x2TQM5PHE1aKRkykuvBTStvEwt2MVEDJzuYt6AXzVuNXhS6vH7g88Rcgex55jZb9mbNgcIxxhAyiKJ4tv3R6l6ZfPEs4JRnLRcG8b40EIGE5O4eiy7kjYuU/hYxVfWZm4+wKYmGV/fChh1kjAPLqbrt/HZmYItHqWbbL28+j19Ih5/oMcrRJU2vFBYw4ip0SXgEGkZ7OR0sM3qsUDN5OuvCVXWVDALDBuOM7sW8HnAILZReVA+Vs4FJ1ZIZu33j2+eQ8qiharnSAo6hbC8hear7M7yKwD2QNshpXDaBI2D4JNB1wU9xKVwx+HubbtlGO0nWNR/GlIg4TZ/85es6+0ycmmq2nEokEVGoBsMKlPqG+K6F2P10OZsi9ZKeIqCfqKnsNvRRQwh4srVKgUYvP4nKRFyo3RbE4fqHp59Vy3GGTJ2sqWXEdaKQg3FcNZ9mWQLaU5QuBTkWgEPGosvYumV4jvbIGdGVZvdVX6l8sKC9Mi7QIcBxpLXSi8ag6BgmVPIaHSJdanKUIM1wCOUddtdcYao39tIXZl0xpAYKZYkpOHG8N9NemYv1Yp6C/TNqTOrwkVz2EMN+pGj8IxiKFeWy92sdnFzPZi60Ehv1GVtOqLdGATBwC24aD6Nvgz/2vhyGBJ5QPA0EeQO8FZ1zowuivWiKD6dTubDRujwqxVuGPDAbJc+1dh6UsYcbKK+w/R4lZ9bMdcbmPWWzS0UdXbem1pyjdUemacpTUFd8IMbWRIcFIZ+bfs+WO0URrW9Aq/TpHFRqbSvUCo+77lW2IC/UMheqD15kw+ntmLiqxvETVzTKy9NVfY4+rodjSA1szT7APJ5DWorpTeADCsbk4j216O6vueK+NkpLnYSh+UV6BRtJTfXzF2pOlq3qzeQJyU brandon rpi mldsa
"
  ];
  hash1 = "$6$QN7ERXz2WXOE6rQu$GusavfQxXKJYbitELj64x6Ea62gl9DcNVqxIO9XBctu5Beud2RBzwmNG.Dl5ih1R2uCKshDrx7/EeBIotvsic0";
  hash2 = "$6$QN7ERXz2WXOE6rQu$GusavfQxXKJYbitELj64x6Ea62gl9DcNVqxIO9XBctu5Beud2RBzwmNG.Dl5ih1R2uCKshDrx7/EeBIotvsic0";
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines.earendel = {};

  flake.modules.nixos.earendel = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        fs-earendel
        server
      ]
      ++ [(modulesPath + "/installer/scan/not-detected.nix")];
  };

  flake.modules.nixos."machine_earendel" = let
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
      "services-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        earendel
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."earendel".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
