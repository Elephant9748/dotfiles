{config, ...}: {
  flake.modules.homeManager.minimal = {
    pkgs,
    config,
    ...
  }: {
    # Let Home Manager install and manage itself.
    # programs.home-manager.enable = true;

    home.packages = with pkgs; [
      fastfetch
      nerd-fonts.jetbrains-mono
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts
      public-sans
      tmux
    ];

    # --------------------------------------------------
    # Due to the home-manager taking so long on boot time
    #             JUST RESTORE MANUAL
    # --------------------------------------------------
  };
}
