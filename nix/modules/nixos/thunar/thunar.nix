{
  flake.modules.nixos.thunar = {pkgs, ...}: {
    programs = {
      thunar = {
        enable = true;
        plugins = with pkgs; [
          gvfs
          tumbler
          thunar-volman
          thunar-archive-plugin
        ];
      };
    };
  };
}
