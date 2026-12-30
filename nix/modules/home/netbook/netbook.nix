topLevel @ {config, ...}: {
  flake.modules.homeManager.netbook = {pkgs, ...}: {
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
      wmctrl
      termusic # issue doesnt pass test need current master branch
      audacity
      signal-desktop
      mpv
      grim
      slurp
      swappy
      localsend
      # gsettings-desktop-schemas
      # glib
      dconf
      # rust-bin.stable.latest.default
      rustup
      iwd
      networkmanager
      networkmanager-libreswan
      networkmanagerapplet
      android-tools
      dust
      # bluetooth
      bluez
      bluez-tools
      bluetui
      gparted-full
      qpwgraph
      vulkan-tools
      glmark2
      mesa-demos
      sunshine
      moonlight-qt
      appimage-run
      # paperpass.packages.${pkgs.stdenv.hostPlatform.system}.default
      image-roll
    ];
  };
}
