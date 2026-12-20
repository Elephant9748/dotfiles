{
  flake.genUsers.user = {
    username,
    rootHash,
    userHash,
  }: {
    flake.modules.nixos.${username} = {
      users = {
        mutableUsers = false;
        users.root = {
          isSystemUser = true;
          hashedPassword = "${rootHash}";
        };
        users.${username} = {
          isNormalUser = true;
          uid = 1000;
          hashedPassword = "${userHash}";
          createHome = true;
          group = "${username}";
          extraGroups = [
            "sudo"
            "${username}"
            "wheel"
            "networkmanager"
          ];
        };
        groups = {
          sudo = {
            gid = 1000;
          };
          ${username} = {
            gid = 1001;
          };
        };
      };
    };
  };
}
