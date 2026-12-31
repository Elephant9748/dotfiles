topLevel @ {config, ...}: {
  flake.modules.homeManager.pc = {pkgs, ...}: {
    # Let Home Manager install and manage itself.
    # programs.home-manager.enable = true;

    imports = with topLevel.config.flake.modules.homeManager; [
      dconf
      xdg
      polkit
      firefox
      waybar
      gtk
      qt
      hyprland
      mango
      gnupg-latest
      # termusic
      hyprpaper
    ];

    # home packages
    home.packages = with pkgs; [
      fastfetch
      alacritty
      nerd-fonts.jetbrains-mono
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
      noto-fonts
      cantarell-fonts
      public-sans
      tmux
      rofi
      wl-clipboard
      imagemagick
      pavucontrol
      pulseaudio
      nwg-look
      rofi-power-menu
      rofi-calc
      cryptomator
      libreoffice
      obs-studio
      qutebrowser
      # firefox-devedition
      wmctrl
      termusic # issue doesnt pass test need current master branch
      audacity
      signal-desktop
      mpv
      grim
      slurp
      localsend
      # gsettings-desktop-schemas
      # glib
      dconf
      # rust-bin.stable.latest.default
      rustup
      # remote access / game stream
      iwd
      networkmanager
      networkmanager-libreswan
      networkmanagerapplet
      android-tools
      dust
      sunshine
      # moonlight-qt
      # moonshine
      nvtopPackages.full
      gparted-full
      qpwgraph
      # steam
      steam-run
      vulkan-tools
      glmark2
      mesa-demos
      appimage-run
      # paperpass.packages.${pkgs.stdenv.hostPlatform.system}.default
      image-roll
      swappy
      scx-loader
    ];
  };
}
