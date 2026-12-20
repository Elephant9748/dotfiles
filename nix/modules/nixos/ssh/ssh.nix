{
  flake.genSSH.ssh = {
    userssh,
    sshAuth,
  }: {
    flake.modules.nixos."ssh-${userssh}" = {pkgs, ...}: {
      programs = {
        ssh = {
          package = pkgs.openssh;
          kexAlgorithms = ["mlkem768x25519-sha256"];
        };
      };
      users = {
        users.${userssh} = {
          openssh.authorizedKeys.keys = sshAuth;
        };
      };
    };
  };
}
