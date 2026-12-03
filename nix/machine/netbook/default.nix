{
  inputs,
  lib,
  pkgs,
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

  networking.hostName = "${lib.elemAt info.hostname 1}";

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
    users.${lib.elemAt info.users 1} = {
      isNormalUser = true;
      createHome = true;
      group = "${lib.elemAt info.users 1}";
      extraGroups = [
        "sudo"
        "${lib.elemAt info.users 1}"
        "wheel"
        "networkmanager"
      ];
      shell = pkgs.fish;
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
        "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVApHJ3LBRE0M8lv+MOiaOR6u7223K/HasYnwYWzbrK6gXQ6kdp+DLf4X+MOOVkl+FpKxtniU5gg8XAaFKF2ZEasDynWKmgp/lUrZujEdn++mPmiKo8ciBYkZm4JfZCf5Gqu4KUff6rzONkiNw/R/hC8uNZP85mFlFNYYFqpNPkOh43pY2M4GyOwUCV7ADmTkcXc9PCaUSnIzfQjYNzTHqzn8X2CINKCDsH8ASzx8+jrQsrQ/WfQIiC6XbyjqUQyaRMK2pd4kRmfr8bvYqLIby5jswQ/yAQjQA4moRxiMISq1BpAnaRycPJ3Wflnnm176HTIm/pQ1xR/3XQQU37BkIHlk5TOB+SBQOajeFBqI/1GJk9Ul1WRAsxTIQsw/JLFY5NkyQpol5nxe4LLIIYdTR1HMwpfqJNuPt6KOJ9iidKoeVYjtL52FiPTdWo0qzuyEbbyfJmwrEWjvErDu9GmbXsKbQ/OXpVyMUNtn1n238W70Q1FqKaCWOj0M70U+CJYIhs5KRxaZwoax2krtQy5GNyc1txDb+0cg8vsbBfXQ50H/KwTshoJpQmUSaARL0cABmcErSelRu4da3jh8cz0XsHDl1ZClDHPGFYEPewoNGDMArEpQsx4XAowjjc6MIpK79QoehLq2CgiVsGPZ/MRIhTjoI8yU+qEPNlwzU7OBFx/D9W8q/boCvsTlzOUnqr257S3s0H/Vz/IbkDOjyT2ETwKXSxS1zBp+KlsdCA3LTTR1PRGlGNwZqKV4ZHjeooMM8GTwGaqpwT3CoY8Xq+DFjze6uO0zkp3kQYoq+HyESo/mJa7sXkJknSoVkr8pXl3/MWc9xYTJwHJvuf88+G9RcuBsCPM61ISYiBgzQCq46DOGbBf33GckcgXIIh0VIWVtxNSqpwDPmZ5178EicPP70forMXWPAkv93vw2BQ+dKvAnI5y8imkdCoQsd5MwK+uxo2WulPtK8//gNL66CEM62gk4ciDXquS/4rPM+DP6nb6lNJrRLuCdESZyVe0AO1ilGyPaDa0j8KhzMV4bHEY/mWQLiChU+HML9v/+8409SO+Ic8cXq2uQ4N/oEjkp2eV+q7sEfdse1XEJANN+CtIsC28jGe2RlxdHECNDY1SNQJlswojbEDR8ELo/poRKOfCCiqv6gxk35gUZuGywsu1J9m54CafVr4o4vFX1Fl397757RbbXiTxlMks/FXAywFHSfU2oRu8Mdh4V2TXpyqqFpRzi6scdZXuGbVD09ngiLRPRykN+iFPFLCFE4H/9psT5DyMU7ZeMxuLlZtDWd9yx39pwlyENPkmJXj86b0ZteRF8J6SStWWebSV8hJ5/wxkII9+H3hkvettWw2zgtn3FR2Ln0VDNn9DdJVGfl3mLTWWG3qTgFPJEeOg1b7f2wWUs5hwIcV1Gq9gB52EkjIMyM+2MAnwrgTlLaxDyrnsTbJjOpumqXEQixqWre8ygz82nBFdGF8vHTn6LZLegmp6moX4SZhVZKapjOq2QZ9x7rQ8Lqvqj4kt9gsqwrQ1cd3ryLxdmhRWv/i37acrvSxsSec4T5tmIznwzbyvyV1UhXuSfu/CoFPC+ZfXVoF33cVFnFlmm3ZM1zbmWRN1/9hKt7S46YDYimdTug9G0YzvuJKKfEIKzu/6X2r2DI/ffFnzOoNlvlfWmpesGPZpvaa23kw/5Fy4J3mpeNVZqvEALpBu44lgN9T3DC6DBHAIZArUp+HOijwyhSh3JgmEz89CgC7ul3/7J2vI0RWDZtSkUG9w/L9AQOn3xgXPBYKv4VGsi2G netbook.nix
"
      ];
    };
    groups = {
      sudo = {
        gid = 1000;
      };
      ${lib.elemAt info.users 1} = {
        gid = 1001;
      };
    };
  };
  networking.firewall.enable = false;
  system.stateVersion = "${info.version}";
}
