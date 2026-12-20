{
  flake.modules.nixos."nix-settings" = {
    nix = {
      settings = {
        extra-substituters = ["https://cache.numtide.com"];
        extra-trusted-public-keys = [
          "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
        ];
        experimental-features = ["nix-command" "flakes"];
        trusted-users = ["kelly" "rigel"];
      };
      gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
      };
    };
  };
}
