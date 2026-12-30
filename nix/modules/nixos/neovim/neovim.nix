{
  flake.modules.nixos.neovim = {
    inputs,
    pkgs,
    ...
  }: {
    programs = {
      neovim = {
        enable = true;
        package = inputs.neovim-nightly.packages."${pkgs.stdenv.hostPlatform.system}".default;
      };
    };
  };
}
