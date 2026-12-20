{
  flake.modules.nixos.console = {pkgs, ...}: {
    console = {
      font = "ter-v16n";
      packages = with pkgs; [terminus_font];
      keyMap = "us";
      useXkbConfig = false; # use xkb.options in tty.
    };
  };
}
