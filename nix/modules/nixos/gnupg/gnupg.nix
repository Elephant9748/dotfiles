{
  flake.modules.nixos.gnupg = {pkgs, ...}: {
    programs = {
      gnupg = {
        agent = {
          enable = true;
          enableSSHSupport = true;
        };
      };
    };
  };
}
