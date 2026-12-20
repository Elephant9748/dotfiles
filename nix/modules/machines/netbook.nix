{
  config,
  lib,
  ...
}: let
  user = "kelly";
  hostname = "Lyra-Aurigae";
  sshauth = [
    "ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVApHJ3LBRE0M8lv+MOiaOR6u7223K/HasYnwYWzbrK6gXQ6kdp+DLf4X+MOOVkl+FpKxtniU5gg8XAaFKF2ZEasDynWKmgp/lUrZujEdn++mPmiKo8ciBYkZm4JfZCf5Gqu4KUff6rzONkiNw/R/hC8uNZP85mFlFNYYFqpNPkOh43pY2M4GyOwUCV7ADmTkcXc9PCaUSnIzfQjYNzTHqzn8X2CINKCDsH8ASzx8+jrQsrQ/WfQIiC6XbyjqUQyaRMK2pd4kRmfr8bvYqLIby5jswQ/yAQjQA4moRxiMISq1BpAnaRycPJ3Wflnnm176HTIm/pQ1xR/3XQQU37BkIHlk5TOB+SBQOajeFBqI/1GJk9Ul1WRAsxTIQsw/JLFY5NkyQpol5nxe4LLIIYdTR1HMwpfqJNuPt6KOJ9iidKoeVYjtL52FiPTdWo0qzuyEbbyfJmwrEWjvErDu9GmbXsKbQ/OXpVyMUNtn1n238W70Q1FqKaCWOj0M70U+CJYIhs5KRxaZwoax2krtQy5GNyc1txDb+0cg8vsbBfXQ50H/KwTshoJpQmUSaARL0cABmcErSelRu4da3jh8cz0XsHDl1ZClDHPGFYEPewoNGDMArEpQsx4XAowjjc6MIpK79QoehLq2CgiVsGPZ/MRIhTjoI8yU+qEPNlwzU7OBFx/D9W8q/boCvsTlzOUnqr257S3s0H/Vz/IbkDOjyT2ETwKXSxS1zBp+KlsdCA3LTTR1PRGlGNwZqKV4ZHjeooMM8GTwGaqpwT3CoY8Xq+DFjze6uO0zkp3kQYoq+HyESo/mJa7sXkJknSoVkr8pXl3/MWc9xYTJwHJvuf88+G9RcuBsCPM61ISYiBgzQCq46DOGbBf33GckcgXIIh0VIWVtxNSqpwDPmZ5178EicPP70forMXWPAkv93vw2BQ+dKvAnI5y8imkdCoQsd5MwK+uxo2WulPtK8//gNL66CEM62gk4ciDXquS/4rPM+DP6nb6lNJrRLuCdESZyVe0AO1ilGyPaDa0j8KhzMV4bHEY/mWQLiChU+HML9v/+8409SO+Ic8cXq2uQ4N/oEjkp2eV+q7sEfdse1XEJANN+CtIsC28jGe2RlxdHECNDY1SNQJlswojbEDR8ELo/poRKOfCCiqv6gxk35gUZuGywsu1J9m54CafVr4o4vFX1Fl397757RbbXiTxlMks/FXAywFHSfU2oRu8Mdh4V2TXpyqqFpRzi6scdZXuGbVD09ngiLRPRykN+iFPFLCFE4H/9psT5DyMU7ZeMxuLlZtDWd9yx39pwlyENPkmJXj86b0ZteRF8J6SStWWebSV8hJ5/wxkII9+H3hkvettWw2zgtn3FR2Ln0VDNn9DdJVGfl3mLTWWG3qTgFPJEeOg1b7f2wWUs5hwIcV1Gq9gB52EkjIMyM+2MAnwrgTlLaxDyrnsTbJjOpumqXEQixqWre8ygz82nBFdGF8vHTn6LZLegmp6moX4SZhVZKapjOq2QZ9x7rQ8Lqvqj4kt9gsqwrQ1cd3ryLxdmhRWv/i37acrvSxsSec4T5tmIznwzbyvyV1UhXuSfu/CoFPC+ZfXVoF33cVFnFlmm3ZM1zbmWRN1/9hKt7S46YDYimdTug9G0YzvuJKKfEIKzu/6X2r2DI/ffFnzOoNlvlfWmpesGPZpvaa23kw/5Fy4J3mpeNVZqvEALpBu44lgN9T3DC6DBHAIZArUp+HOijwyhSh3JgmEz89CgC7ul3/7J2vI0RWDZtSkUG9w/L9AQOn3xgXPBYKv4VGsi2G netbook.nix"
  ];
  hash1 = "$6$XRjYy1DlWlZcf7f5$ntP/h4M5bPMKx4.mAgeKT/V7/iEn/JAEXZ0TEy0Q3xddZrLnCNh34P3gRTPK2ojmpvFJdqxUZk.P2mTV0mML.1";
  hash2 = "$6$XRjYy1DlWlZcf7f5$ntP/h4M5bPMKx4.mAgeKT/V7/iEn/JAEXZ0TEy0Q3xddZrLnCNh34P3gRTPK2ojmpvFJdqxUZk.P2mTV0mML.1";
in {
  # this for paramter or attrs that share accross modules.<name>

  # flake/host-config.nix
  nixosMachines.netbook = {};

  flake.modules.nixos.netbook = {modulesPath, ...}: {
    imports = with config.flake.modules.nixos;
      [
        fs-netbook
        graphics
        microcode-intel
        desktop
      ]
      ++ [(modulesPath + "/installer/scan/not-detected.nix")];
  };

  flake.modules.nixos."machine_netbook" = let
    # auto generate modules
    cfgParams = {
      "network-${hostname}" = config.flake.genNetwork.network {hostname = hostname;};
      "${user}" = config.flake.genUsers.user {
        username = user;
        rootHash = hash1;
        userHash = hash2;
      };
      "home-manager-${hostname}" = config.flake.genHomeManager.manager {
        userHomeManager = user;
        hostHomeManager = hostname;
        fullHome = true;
        versionHome = config.nixosMachines.netbook.version;
      };

      "boot-netbook-${hostname}" = config.flake.bootNetbook.netbook {
        hostNetbook = hostname;
      };
      "ssh-${user}" = config.flake.genSSH.ssh {
        userssh = user;
        sshAuth = sshauth;
      };
      "fish-${user}" = config.flake.genFishShell.fish {userfish = user;};
      "services-netbook-${hostname}" = config.flake.genServices.service "${user}" "${hostname}";
    };
  in {
    imports = with config.flake.modules.nixos;
      [
        netbook
      ]
      ++ lib.mapAttrsToList (name: genflake: genflake.flake.modules.nixos."${name}") cfgParams;

    system.stateVersion = "${config.nixosMachines."netbook".version}";
    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  };
}
