{
  flake.modules.homeManager.dconf = {
    # themes gtk using dconf
    dconf = {
      enable = true;
      settings = {
        # to get this value do : dconf dump /
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          theme = "Kripton-standard-buttons-v40";
          icon-theme = "Pop";
          # cursor-size=24 # --> handle directly by hypr config
          # cursor-theme="Adwaita";
          font-antialiasing = "grayscale";
          font-hinting = "slight";
          font-name = "Cantarell 10";
          font-rgba-order = "rgb";
          gtk-theme = "Kripton-standard-buttons-v40";
          text-scaling-factor = 0.86;
          toolbar-icons-size = "small";
          toolbar-style = "both-horiz";
          # text-scaling-factor = lib.hm.gvariant.mkDouble 0.86;
          # scaling-factor = lib.hm.gvariant.mkUint32 2;
        };
      };
    };
  };
}
