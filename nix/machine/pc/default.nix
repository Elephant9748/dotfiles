{
  inputs,
  pkgs,
  lib,
  info,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nix
    # ../../modules/apparmor.nix
    # ../../modules/plymouth.nix
    # ../../modules/v4l2loopback.nix
    ../../users
  ];

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "${lib.elemAt info.hostname 2}";

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "ter-v16n";
    packages = with pkgs; [terminus_font];
    keyMap = "us";
    useXkbConfig = false; # use xkb.options in tty.
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users = {
    users.root = {
      shell = pkgs.fish;
      useDefaultShell = true;
    };
    users.${lib.elemAt info.users 2} = {
      isNormalUser = true;
      createHome = true;
      group = "${lib.elemAt info.users 2}";
      extraGroups = [
        "sudo"
        "${lib.elemAt info.users 2}"
        "wheel"
        "networkmanager"
      ];
      shell = pkgs.fish;
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAoW82NNPw8Mu0i2WutHOoEuJnciK1b1PyBcdTDTYXEbF8frtzBueeSRHKs1zcx6W/G35CrjSSLN1RN5Sg8Q2PbBEA/5QFVH3vTVgv9tGBHBuUGHW1eh4EYC45LrD5AOdnXhGTt2NccGGsrqjHlpDd9REgchb2ebza+wgKZWLVL6KnFC+TdJuRG8velcGl4Gw+E1xRETkPK6Z/shtF7zaTTN8em088R8SzFBJEpFSkpWTwbS/8IuDd5C8bsWGfwhHRr8nlOb+hyVU4O7fhGq0luTDR5YRRa/YZ5yW9QmlKbdfhWppoXTiSUWhFB60HYP71Ip0d9OaLuk1ivjFjZ5ebAVR7ppwG5tooaOzuzIVgOjEEFWbI/FZkEvbD7fSlE3mynB7CEN81IQgq90lMLF3C6njrNnbxGhr+h7HLSe/DKEiQUxL3s58yT3k/6fsbWkZrLvXmUHwyHHb/K/IaitJuzh3ldYPPucCBO8qkUOrymqFvbJFMcEEIkJ7djAx+aHXOW0A4+zV5rqOkHGJcdUOI+ENk92PT6c0BLK/HiQ4iFlLoYHhqCAD0ncwURlfod0X0yxt+mrYwiIqhPzPcjtBjDsF74V9xTFXRa/jGK8ldq+sjMzFmsBjXKCty2kS1zigGE3JY3zky/Ii2nshvfSlaH7lq1W1TW5iIyowH3ug5AHJt8ZyZRHQwoxQ6T5dkbU7akH1bkQmYo7bLTtvT10ceAUtk5fpbHnALWmsjEOCUTQ0pGxdGb6sgUz0+xONWqrriX02lF2S6wF58nowMCsUR0ZRW8HuxZRk4VpuDW8O2xchAwBnd7NYTbpA4/23qyQH/bxGFPbhVOJnSGKBBCC3No6QvsxrYtaY8cppvuz7iu2wOoqdwhIdQWQusOJ0s6b9pl/Urn9vugZmM6oJ9TQhkWlmd8Xmi9eXH3J2Hgqr8MpqwO12NEbyu7gywnT9G4JqG/ifpr7jqAo66zS/wopm1pQ+4MC6rG8Xdb4gQnhL3w2IMqE/MC8CH0X47joumQfYmK626hbRYa2IA4UoBQ1m3pW6q+WaKI1XWJnc56+4psRAUAoSiQPEpZnud8PMjgPmMiQmMXY9p5/TOa1tOB/A1PrKsdK5TfthvuW1YI97N+MgE96ELHPPrz8iDmrX7qYXnnhQTaZLc13Uw3SzmGxjQUdXgPsQvJ4FF2h4nJkPAEcFGUwNfjl1S1mCQGs3LnulfuZR7sX9sO18smdKeHeOI0U72PtXxgcR78wpqKzgz5cFN+22C8DuY63j0hMx0/5H+dqd/CIp4FogCfaIIz9ASi+8ng7utEG3Xp++JNm2gPBtYqtXSJHuzbK9RyTzkKemHUXOGiAvuMSa1iPmVRYYpZIc3cUBc2pI0obuLbQ3GInuon7bSior4qRNFj+LIVrxDD6cDgqqLiTWUCpGtXLe5UKZjzMNkRouqgLFiWv1qZnJjeZ3zhjxI6VxeHZcTgGlliV/gK0FoUy+nVerpXiEd7PSbj9Ae8EL92i3xgtcrZVmiv1C4EIYf4eWpE3ubXKfCzJ/AVKleZzRJV9aFvnyokp1wTM0PglRkXxo/ikp8mUth6DcsFK7TYrJuy0c0MJ0C+6oXEY8IukvXMM8fk36hZqAADb6yNnOC1mkekSlJWNPkrdinZJuWtIBSnjfOh23XVQXYCbZeJL/0pyCEmkF+rL+bLlcgPGcChDgByHJ09bR6mo2MgWC8eHoYdCuKsrt7PRucLih42I8PChhNpQLFtMBntYrlO8mE5wZ3NNm3MgymnkMLOPERpGz1gc7DJ1Px pc.nix
"
      ];
    };
    groups = {
      sudo = {
        gid = 1000;
      };
      ${lib.elemAt info.users 2} = {
        gid = 1001;
      };
    };
  };

  networking.firewall.enable = false;
  system.stateVersion = "${info.version}";
}
